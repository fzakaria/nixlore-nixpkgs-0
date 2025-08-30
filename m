From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] easyloggingpp: drop postInstall
Date: Sat, 30 Aug 2025 12:53:07 +0000
Message-ID: <438611.patch.238229fcc2b4@nixpkgs.nixlore.dev>
In-Reply-To: <438611@nixpkgs.nixlore.dev>
References: <438611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438611/commits/238229fcc2b49c4bb504cfb053b5f265d1de5f6c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The required installation is handled correctly by cmake.
---
 pkgs/by-name/ea/easyloggingpp/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ea/easyloggingpp/package.nix b/pkgs/by-name/ea/easyloggingpp/package.nix
index 0583aae472f8..d92b2684662a 100644
--- a/pkgs/by-name/ea/easyloggingpp/package.nix
+++ b/pkgs/by-name/ea/easyloggingpp/package.nix
@@ -22,10 +22,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ gtest ];
   cmakeFlags = [ "-Dtest=ON" ];
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux " -pthread";
-  postInstall = ''
-    mkdir -p $out/include
-    cp ../src/easylogging++.cc $out/include
-  '';
   meta = {
     description = "C++ logging library";
     homepage = "https://github.com/amrayn/easyloggingpp";
