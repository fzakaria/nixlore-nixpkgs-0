From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] gurk-rs: prepare for structuredAttrs by moving OPENSSL_NO_VENDOR into env
Date: Fri, 19 Dec 2025 22:21:04 +0000
Message-ID: <472529.patch.ae71a9ea6167@nixpkgs.nixlore.dev>
In-Reply-To: <472529@nixpkgs.nixlore.dev>
References: <472529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472529/commits/ae71a9ea616707ca6afcd69ad29b2279b215979c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurk-rs/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index 772cd6476092..ac0db5ce49fd 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -37,15 +37,16 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ openssl ];
 
-  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-framework"
-    "AppKit"
-  ];
+  env = {
+    NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      "-framework"
+      "AppKit"
+    ];
+    OPENSSL_NO_VENDOR = true;
+  };
 
   PROTOC = "${pkgsBuildHost.protobuf}/bin/protoc";
 
-  OPENSSL_NO_VENDOR = true;
-
   useNextest = true;
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
