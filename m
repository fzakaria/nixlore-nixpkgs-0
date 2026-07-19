From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushell: add withPlugins using makeBinaryWrapper
Date: Sun, 19 Jul 2026 07:55:38 +0000
Message-ID: <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446/commits/197bd2c6a07b3ea22df2019ecc954504148e0264
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds a test.
---
 pkgs/by-name/nu/nushell/package.nix           |  4 ++
 .../nu/nushell/plugins/test-with-plugins.nix  | 29 +++++++++
 pkgs/by-name/nu/nushell/with-plugins.nix      | 64 +++++++++++++++++++
 3 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix
 create mode 100644 pkgs/by-name/nu/nushell/with-plugins.nix

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 380417bc1f7d..672a91666371 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -17,6 +17,7 @@
   curlMinimal,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  callPackage,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -102,6 +103,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     shellPath = "/bin/nu";
     updateScript = nix-update-script { };
+
+    withPlugins = plugins: callPackage ./with-plugins.nix { inherit plugins; };
+    tests.withPlugins = callPackage ./plugins/test-with-plugins.nix { };
   };
 
   meta = {
diff --git a/pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix b/pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix
new file mode 100644
index 000000000000..a2bcfd3a2df4
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix
@@ -0,0 +1,29 @@
+{
+  runCommand,
+  nushell,
+  nushellPlugins,
+}:
+let
+  nuWithPlugins = nushell.withPlugins (
+    with nushellPlugins;
+    [
+      formats
+      polars
+    ]
+  );
+in
+runCommand "nushell-with-plugins-test" { } ''
+    mkdir $out
+
+    # Verify that a wrapped nushell loads plugins without XDG_DATA_DIRS
+    # and/or a config, etc.
+    output=$(env -u XDG_DATA_DIRS HOME=/homeless-shelter ${nuWithPlugins}/bin/nu --no-config-file -c "'a=1
+  b=2' | from ini | to json")
+
+    if ! echo "$output" | grep -q '"a": "1"'; then
+      echo "FAIL: formats plugin did not load: 'from ini' produced no expected output."
+      echo "--- output ---"
+      echo "$output"
+      exit 1
+    fi
+''
diff --git a/pkgs/by-name/nu/nushell/with-plugins.nix b/pkgs/by-name/nu/nushell/with-plugins.nix
new file mode 100644
index 000000000000..748c67395d09
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/with-plugins.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  symlinkJoin,
+  makeBinaryWrapper,
+  nushell,
+  plugins ? [ ],
+}:
+/*
+  `plugins`
+   :  A list of nushell plugins to install alongside nushell. Here's an example:
+
+      ~~~
+      pkgs.nushell.withPlugins [
+        nushellPlugins.formats
+        nushellPlugins.query
+        nushellPlugins.polars
+      ]
+      ~~~
+
+    Plugins get placed in lib/nushell/plugins and get loaded via the
+    --plugins CLI flag. They'll work in both interactive and non-interactive
+    shells, but the downside is if you want to change or disable plugins,
+    you'll have to rebuild.
+
+    So: use `nushell.withPlugins` for devShells and non-interactive shells
+    where you can't modify the plugin registry first (e.g. if there's no
+    writeable home directory). Use nixos' `programs.nushell.plugins` for
+    interactive shells.
+*/
+symlinkJoin {
+  inherit (nushell) version;
+  pname = "${nushell.pname}-with-plugins";
+
+  paths = [ nushell ] ++ plugins;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  postBuild = ''
+    # Move plugin binaries from bin/ to lib/nushell/plugins/ so they
+    # don't pollute PATH.
+    mkdir -p $out/lib/nushell/plugins
+
+    # `nu --plugins` is not variadic despite the docs; each plugin needs its
+    # own `--plugins` flag. See https://www.nushell.sh/book/plugins.html
+    pluginFlags=""
+    ${lib.concatMapStringsSep "\n" (
+      p:
+      let
+        pluginName = baseNameOf (lib.getExe p);
+      in
+      ''
+        mv "$out/bin/${pluginName}" "$out/lib/nushell/plugins/${pluginName}"
+        pluginFlags="$pluginFlags --plugins $out/lib/nushell/plugins/${pluginName}"
+      ''
+    ) plugins}
+
+    wrapProgram $out/bin/nu --add-flags "$pluginFlags"
+  '';
+
+  meta = removeAttrs nushell.meta [
+    "name"
+    "outputsToInstall"
+    "position"
+  ];
+}
