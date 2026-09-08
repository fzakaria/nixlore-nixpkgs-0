From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.cangjie: fix version, modernize, switch upstream
Date: Tue, 08 Sep 2026 00:52:32 +0000
Message-ID: <561108.patch.76ce80ce9666@nixpkgs.nixlore.dev>
In-Reply-To: <561108@nixpkgs.nixlore.dev>
References: <561108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561108/commits/76ce80ce966690d51779a42b4070e5058b4223a4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-cangjie/default.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
index c4c9196784a7..d90690304126 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGitLab,
   gettext,
   pkg-config,
   wrapGAppsHook3,
@@ -29,13 +29,17 @@ let
 in
 stdenv.mkDerivation {
   pname = "ibus-cangjie";
-  version = "unstable-2023-07-25";
+  version = "2.4-unstable-2023-07-24";
 
-  src = fetchFromGitHub {
-    owner = "Cangjians";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "Cangjie";
     repo = "ibus-cangjie";
     rev = "46c36f578047bb3cb2ce777217abf528649bc58d";
-    sha256 = "sha256-msVqWougc40bVXIonJA6K/VgurnDeR2TdtGKfd9rzwM=";
+    hash = "sha256-msVqWougc40bVXIonJA6K/VgurnDeR2TdtGKfd9rzwM=";
   };
 
   buildInputs = [
@@ -52,6 +56,7 @@ stdenv.mkDerivation {
     gettext
     gobject-introspection
     pkg-config
+    python3
     wrapGAppsHook3
   ];
 
@@ -69,7 +74,7 @@ stdenv.mkDerivation {
     isIbusEngine = true;
     description = "IBus engine for users of the Cangjie and Quick input methods";
     mainProgram = "ibus-setup-cangjie";
-    homepage = "https://github.com/Cangjians/ibus-cangjie";
+    homepage = "https://gitlab.freedesktop.org/cangjie/ibus-cangjie";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
