From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teleport: Add zstd and aws-lc as buildInputs
Date: Thu, 10 Dec 2026 21:41:24 +0000
Message-ID: <600511.patch.b5a9f820e178@nixpkgs.nixlore.dev>
In-Reply-To: <600511@nixpkgs.nixlore.dev>
References: <600511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600511/commits/b5a9f820e1784f84c9b77e8ca997d9fe3eabafdc
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/teleport/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index 8ef8e9780d78..9f05860159d3 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -10,6 +10,8 @@
   nodejs,
   openssl,
   pkg-config,
+  aws-lc,
+  zstd,
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -52,7 +54,11 @@ let
 
     buildAndTestSubdir = "lib/srv/desktop/rdp/rdpclient";
 
-    buildInputs = [ openssl ];
+    buildInputs = [
+      openssl
+      aws-lc
+      zstd
+    ];
     nativeBuildInputs = [ pkg-config ];
 
     # https://github.com/NixOS/nixpkgs/issues/161570 ,
@@ -87,6 +93,10 @@ let
       hash = pnpmHash;
     };
 
+    buildInputs = [
+      zstd
+    ];
+
     nativeBuildInputs = [
       binaryen
       cargo
