From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] easyloggingpp: cleanup
Date: Sat, 30 Aug 2025 12:53:08 +0000
Message-ID: <438611.patch.435d036d70fb@nixpkgs.nixlore.dev>
In-Reply-To: <438611@nixpkgs.nixlore.dev>
References: <438611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438611/commits/435d036d70fbe522bb9d218f8f93a57c0efb108e
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyloggingpp/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ea/easyloggingpp/package.nix b/pkgs/by-name/ea/easyloggingpp/package.nix
index d92b2684662a..f389de9a1dc6 100644
--- a/pkgs/by-name/ea/easyloggingpp/package.nix
+++ b/pkgs/by-name/ea/easyloggingpp/package.nix
@@ -8,25 +8,32 @@
   cmake,
   gtest,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "easyloggingpp";
   version = "9.97.1";
+
   src = fetchFromGitHub {
-    owner = "amrayn";
+    owner = "abumq";
     repo = "easyloggingpp";
-    rev = "v${version}";
-    sha256 = "sha256-R4NdwsUywgJoK5E/OdZXFds6iBKOsMa0E+2PDdQbV6E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R4NdwsUywgJoK5E/OdZXFds6iBKOsMa0E+2PDdQbV6E=";
   };
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [ gtest ];
-  cmakeFlags = [ "-Dtest=ON" ];
+
+  cmakeFlags = [ (lib.cmakeBool "test" true) ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux " -pthread";
+
   meta = {
     description = "C++ logging library";
-    homepage = "https://github.com/amrayn/easyloggingpp";
+    homepage = "https://github.com/abumq/easyloggingpp";
+    changelog = "https://github.com/abumq/easyloggingpp/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ acowley ];
     platforms = lib.platforms.all;
   };
-}
+})
