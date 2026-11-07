From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili-tui: fix build & enable __structuredAttrs
Date: Sat, 07 Nov 2026 16:46:15 +0000
Message-ID: <584568.patch.7d0575bbce4a@nixpkgs.nixlore.dev>
In-Reply-To: <584568@nixpkgs.nixlore.dev>
References: <584568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584568/commits/7d0575bbce4aa060127b6c1b77cd0e7e7927a992
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili-tui/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
index 1442cbbff5cb..0be4d171fa8e 100644
--- a/pkgs/by-name/bi/bilibili-tui/package.nix
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -6,6 +6,7 @@
   stdenv,
   pkg-config,
   makeBinaryWrapper,
+  aws-lc,
   openssl,
   cacert,
   mpv-unwrapped,
@@ -16,6 +17,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bilibili-tui";
   version = "1.0.14";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MareDevi";
@@ -28,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) pkg-config;
+    pkg-config
+  ];
 
-  buildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) openssl;
+  buildInputs = [ aws-lc ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) openssl;
 
   env.OPENSSL_NO_VENDOR = true;
 
