From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscriptenPackages.xmlmirror: fix version, update fetcher
Date: Thu, 30 Jul 2026 00:11:27 +0000
Message-ID: <547253.patch.cf9837a51a82@nixpkgs.nixlore.dev>
In-Reply-To: <547253@nixpkgs.nixlore.dev>
References: <547253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547253/commits/cf9837a51a82955fdaa376dc2d55cf02e9f73a26
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 50053381acef..ac481a741505 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -92,7 +92,7 @@ rec {
 
   xmlmirror = pkgs.buildEmscriptenPackage rec {
     pname = "xmlmirror";
-    version = "unstable-2016-06-05";
+    version = "0-unstable-2016-06-05";
 
     buildInputs = [
       libtool
@@ -109,10 +109,11 @@ rec {
       automake
     ];
 
-    src = pkgs.fetchgit {
-      url = "https://gitlab.com/odfplugfest/xmlmirror.git";
+    src = pkgs.fetchFromGitLab {
+      owner = "odfplugfest";
+      repo = "xmlmirror";
       rev = "4fd7e86f7c9526b8f4c1733e5c8b45175860a8fd";
-      sha256 = "1jasdqnbdnb83wbcnyrp32f36w3xwhwp0wq8lwwmhqagxrij1r4b";
+      hash = "sha256-i+QgY+5PYVg5pwhzcDnkfXAznBg3e8sWH2jZtixuWsk=";
     };
 
     configurePhase = ''
