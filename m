From: "Valyn Tyler" <git@valyntyler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziFlavors.gruvbox-dark: init
Date: Mon, 22 Dec 2025 16:44:15 +0000
Message-ID: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
In-Reply-To: <473362@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362/commits/a0877fad588bd06fa91cd54447b6e98dd58b2f58
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
---
 pkgs/by-name/ya/yazi/flavors/default.nix      | 13 +++++++++
 .../ya/yazi/flavors/gruvbox-dark/default.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/flavors/default.nix
 create mode 100644 pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix

diff --git a/pkgs/by-name/ya/yazi/flavors/default.nix b/pkgs/by-name/ya/yazi/flavors/default.nix
new file mode 100644
index 000000000000..6b781c3f6f74
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/flavors/default.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  callPackage,
+}:
+let
+  root = ./.;
+  call = name: callPackage (root + "/${name}") { };
+in
+lib.pipe root [
+  builtins.readDir
+  (lib.filterAttrs (_: type: type == "directory"))
+  (builtins.mapAttrs (name: _: call name))
+]
diff --git a/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
new file mode 100644
index 000000000000..86a67255ce8a
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "gruvbox-dark";
+  version = "0-unstable-2026-05-13";
+  src = fetchFromGitHub {
+    owner = "bennyyip";
+    repo = "gruvbox-dark.yazi";
+    rev = "619fdc5844db0c04f6115a62cf218e707de2821e";
+    hash = "sha256-Y/i+eS04T2+Sg/Z7/CGbuQHo5jxewXIgORTQm25uQb4=";
+  };
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src/* -t $out
+
+    runHook postInstall
+  '';
+  meta = {
+    description = "Gruvbox Dark Flavor for Yazi";
+    homepage = "https://github.com/bennyyip/gruvbox-dark.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [valyntyler];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ce0720b47d2..4cf745d7ac6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14131,6 +14131,8 @@ with pkgs;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
+  yaziFlavors = recurseIntoAttrs (callPackage ../by-name/ya/yazi/flavors { });
+
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
