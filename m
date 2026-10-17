From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314FreeThreading.pkgs.boost: fix build
Date: Sat, 17 Oct 2026 01:47:16 +0000
Message-ID: <575076.patch.f8ae87e89bb1@nixpkgs.nixlore.dev>
In-Reply-To: <575076@nixpkgs.nixlore.dev>
References: <575076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575076/commits/f8ae87e89bb12b3bef52aa274dc6c60458c24684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 47585b4a0515..b33d31a5f3d4 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -368,7 +368,7 @@ stdenv.mkDerivation {
     + lib.optionalString enablePython ''
       cat << EOF >> user-config.jam
       using python : : ${python.pythonOnBuildForHost.interpreter}
-        : ${python}/include/python${python.pythonVersion}
+        : ${python}/include/${python.libPrefix}
         : ${python}/lib
         ;
       EOF
