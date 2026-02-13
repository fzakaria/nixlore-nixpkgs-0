From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] reaction-plugins: init
Date: Fri, 13 Feb 2026 10:07:36 +0000
Message-ID: <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
In-Reply-To: <490062@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062/commits/0f1dc709de61d2ea539d687797e795ee8239fea5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/package.nix          |  9 +++--
 pkgs/by-name/re/reaction/plugins/default.nix  | 37 +++++++++++++++++++
 .../plugins/reaction-plugin-ipset.nix         | 14 +++++++
 .../plugins/reaction-plugin-virtual.nix       |  5 +++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 64 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/re/reaction/plugins/default.nix
 create mode 100644 pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
 create mode 100644 pkgs/by-name/re/reaction/plugins/reaction-plugin-virtual.nix

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index de94c20e9d9b..4edea0b94ab5 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   rustPlatform,
   fetchFromGitLab,
 
@@ -67,9 +68,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
-  passthru.tests = { inherit (nixosTests) reaction reaction-firewall; };
-  passthru.plugins = reaction-plugins;
+  passthru = {
+    inherit (callPackage ./plugins { }) mkReactionPlugin plugins;
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) reaction reaction-firewall; };
+  };
 
   meta = {
     changelog = "https://framagit.org/ppom/reaction/-/releases/v${finalAttrs.version}";
diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
new file mode 100644
index 000000000000..c6a7fa124699
--- /dev/null
+++ b/pkgs/by-name/re/reaction/plugins/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  callPackage,
+  reaction,
+}:
+{
+  # NOTE: plugins are binaries, so no special integration with the derivation is required
+  # mkReactionPlugin is meant for only official plugins living in the reaction source tree
+  mkReactionPlugin =
+    name: extra:
+    rustPlatform.buildRustPackage (
+      {
+        pname = name;
+        inherit (reaction) version src cargoHash;
+        buildAndTestSubdir = "plugins/${name}";
+
+        meta = {
+          changelog = "https://framagit.org/ppom/reaction/-/releases/v${reaction.version}";
+          description = "Official reaction plugin ${name}";
+          homepage = "https://framagit.org/ppom/reaction";
+          license = lib.licenses.agpl3Plus;
+          mainProgram = name;
+          maintainers = with lib.maintainers; [ ppom ];
+          platforms = lib.platforms.unix;
+          teams = [ lib.teams.ngi ];
+        };
+      }
+      // extra
+    );
+
+  # capture all plugins except default.nix (this file)
+  plugins = lib.removeAttrs (lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ./.;
+  }) [ "default" ];
+}
diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
new file mode 100644
index 000000000000..23ae70ee4f57
--- /dev/null
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
@@ -0,0 +1,14 @@
+{
+  ipset,
+  pkg-config,
+  rustPlatform,
+  reaction,
+  ...
+}:
+reaction.mkReactionPlugin "reaction-plugin-ipset" {
+  buildInputs = [ ipset ];
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+}
diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-virtual.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-virtual.nix
new file mode 100644
index 000000000000..049a96613285
--- /dev/null
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-virtual.nix
@@ -0,0 +1,5 @@
+{
+  reaction,
+  ...
+}:
+reaction.mkReactionPlugin "reaction-plugin-virtual" { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..4f4531fbf6a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3878,6 +3878,8 @@ with pkgs;
 
   dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
 
+  reaction-plugins = reaction.passthru.plugins;
+
   elm2nix = haskell.lib.compose.justStaticExecutables haskellPackages.elm2nix;
 
   elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
