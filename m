From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kdePackages.kquickimageedit: 0.6.1 -> 0.7.0.1
Date: Thu, 10 Sep 2026 17:07:33 +0000
Message-ID: <561955.patch.17f06ca2804d@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955/commits/17f06ca2804d654311f1a3e144406a2257857792
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kquickimageedit/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
index 561d4cd3d357..2db1b21b8712 100644
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -6,19 +6,20 @@
   kdePackages,
   qtbase,
   qtdeclarative,
+  libhwy,
   opencv,
 }:
 
 stdenv.mkDerivation rec {
   pname = "kquickimageeditor";
-  version = "0.6.1";
+  version = "0.7.0.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "kquickimageeditor";
     rev = "v${version}";
-    sha256 = "sha256-MluY8nkMtg1uLAStDZFDxyJoeDrcp3smZ4U5IG5sXMk=";
+    sha256 = "sha256-xNMXEVU/fflaHbDSgTwsj1QcH77CUFCgPJI5f60TEEg=";
   };
 
   nativeBuildInputs = [
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     kdePackages.kirigami
     qtbase
     qtdeclarative
+    libhwy
     (opencv.override {
       enableCuda = false; # fails to compile, disabled in case someone sets config.cudaSupport
       enabledModules = [
