From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sss_code: fix build with Clang/on Darwin
Date: Mon, 04 May 2026 15:00:00 +0000
Message-ID: <516538.patch.f501d1d46247@nixpkgs.nixlore.dev>
In-Reply-To: <516538@nixpkgs.nixlore.dev>
References: <516538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516538/commits/f501d1d46247f2b14a93c55a0bd8acc51d952699
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sss_code/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
index b52af76b86df..3da0e36b08b9 100644
--- a/pkgs/by-name/ss/sss_code/package.nix
+++ b/pkgs/by-name/ss/sss_code/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   fontconfig,
   libiconv,
+  writableTmpDirAsHomeHook,
   oniguruma,
   stdenv,
   libxcb,
@@ -28,7 +29,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "sss_code"
   ];
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.buildPlatform.isDarwin [ libiconv ];
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    libiconv
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    writableTmpDirAsHomeHook
+  ];
 
   buildInputs = [
     fontconfig
