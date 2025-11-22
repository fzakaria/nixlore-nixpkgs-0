From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnop: fix build
Date: Sat, 22 Nov 2025 18:09:58 +0000
Message-ID: <464058.patch.346c300dc3dc@nixpkgs.nixlore.dev>
In-Reply-To: <464058@nixpkgs.nixlore.dev>
References: <464058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464058/commits/346c300dc3dc2a0e3e564cd453b4936e367e1c14
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnop/package.nix b/pkgs/by-name/li/libnop/package.nix
index f1eeb531bc11..fab806cb10d8 100644
--- a/pkgs/by-name/li/libnop/package.nix
+++ b/pkgs/by-name/li/libnop/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gtest ];
 
   # Add optimization flags to address _FORTIFY_SOURCE warning
-  NIX_CFLAGS_COMPILE = [ "-O1" ];
+  NIX_CFLAGS_COMPILE = [
+    "-O1"
+    "-std=c++17"
+  ];
 
   installPhase = ''
     runHook preInstall
