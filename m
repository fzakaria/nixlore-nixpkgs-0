From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nushellPlugins: add compatibility tests
Date: Mon, 24 Aug 2026 09:38:21 +0000
Message-ID: <556007.patch.824a4b90df26@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007/commits/824a4b90df26d8487e6283c1227d28686a509e9d
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix           |  5 +-
 .../nu/nushell/plugins/test-plugin-compat.nix | 47 +++++++++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/test-plugin-compat.nix

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index d8fed2d39945..5c957f316778 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -114,7 +114,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
 
     withPlugins = plugins: callPackage ./with-plugins.nix { inherit plugins; };
-    tests.withPlugins = callPackage ./plugins/test-with-plugins.nix { };
+    tests = {
+      withPlugins = callPackage ./plugins/test-with-plugins.nix { };
+      pluginCompat = callPackage ./plugins/test-plugin-compat.nix { };
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/nu/nushell/plugins/test-plugin-compat.nix b/pkgs/by-name/nu/nushell/plugins/test-plugin-compat.nix
new file mode 100644
index 000000000000..0057ad4bfadb
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/test-plugin-compat.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  nushell,
+  nushellPlugins,
+}:
+let
+  # Nushell refuses to load a plugin that was not compiled against its own
+  # major/minor version, and nothing about building a plugin catches that: a
+  # stale plugin builds fine and only fails when nu tries to load it. So a
+  # nushell bump silently breaks every plugin not updated in lockstep. Load all
+  # of them here so that shows up in the build instead of on a user's machine.
+  # tryEval steps over the removal aliases, which throw when forced.
+  plugins = lib.filter (
+    p: lib.isDerivation p && lib.meta.availableOn stdenv.hostPlatform p && !(p.meta.broken or false)
+  ) (lib.filter (p: (builtins.tryEval p).success) (lib.attrValues nushellPlugins));
+
+  nuWithPlugins = nushell.withPlugins plugins;
+
+  # `plugin list` reports plugins by their registered name, which is the
+  # mainProgram without the `nu_plugin_` prefix.
+  expected = lib.sort (a: b: a < b) (
+    lib.map (p: lib.removePrefix "nu_plugin_" (baseNameOf (lib.getExe p))) plugins
+  );
+in
+runCommand "nushell-plugin-compat-test" { } ''
+  expected=${lib.escapeShellArg (lib.concatStringsSep "\n" expected)}
+
+  # nu exits non-zero when a plugin fails to load; keep going so the
+  # comparison below can report which one it was.
+  actual=$(env -u XDG_DATA_DIRS HOME=/homeless-shelter \
+    ${nuWithPlugins}/bin/nu --no-config-file -c 'plugin list | get name | sort | to text' 2>&1 || true)
+
+  if [ "$actual" != "$expected" ]; then
+    echo "FAIL: the set of loadable plugins does not match the set of non-broken plugins."
+    echo "A plugin that fails to load is compiled for a different nushell version;"
+    echo "either update it, or mark it broken in its package.nix."
+    echo "--- expected ---"
+    echo "$expected"
+    echo "--- actual ---"
+    echo "$actual"
+    exit 1
+  fi
+
+  touch $out
+''
