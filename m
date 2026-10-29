From: "asleepyskye" <skye@vixen.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] binaryen: set OSX deployment target
Date: Thu, 29 Oct 2026 06:10:04 +0000
Message-ID: <580394.patch.0bb5309d7be3@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/0bb5309d7be3b5981e943ba4623c26af9889cac1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/binaryen/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 841b4ae598c6..e44d49bb8700 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
     fi
   '';
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
+  ];
+
   nativeCheckInputs = [
     lit
     nodejs
