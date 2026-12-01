From: "ByteZ1337" <42820438+ByteZ1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.inc: init at 0.117.0
Date: Tue, 01 Dec 2026 17:24:25 +0000
Message-ID: <596193.patch.3412a2a6b1b9@nixpkgs.nixlore.dev>
In-Reply-To: <596193@nixpkgs.nixlore.dev>
References: <596193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596193/commits/3412a2a6b1b9562ad468e409e2c0b0c3896f964f
X-GitHub-Login: ByteZ1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  1 +
 .../nu/nushell/plugins/inc/package.nix        | 35 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/inc/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 6ae93796e060..5e55bdb875d8 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -12,6 +12,7 @@
   gstat = callPackage ./gstat/package.nix { };
   hcl = callPackage ./hcl/package.nix { };
   highlight = callPackage ./highlight/package.nix { };
+  inc = callPackage ./inc/package.nix { };
   net = callPackage ./net/package.nix { };
   polars = callPackage ./polars/package.nix { };
   query = callPackage ./query/package.nix { };
diff --git a/pkgs/by-name/nu/nushell/plugins/inc/package.nix b/pkgs/by-name/nu/nushell/plugins/inc/package.nix
new file mode 100644
index 000000000000..a285d43c0900
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/inc/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  nushell,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_inc";
+  inherit (nushell)
+    version
+    src
+    cargoHash
+    ;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  buildAndTestSubdir = "crates/nu_plugin_inc";
+
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
+
+  meta = {
+    description = "Nushell plugin to increment versions";
+    mainProgram = "nu_plugin_inc";
+    homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_inc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ creepycode ];
+  };
+})
