From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xh: use system `oniguruma`
Date: Tue, 27 Oct 2026 20:49:45 +0000
Message-ID: <579787.patch.cd81434678a4@nixpkgs.nixlore.dev>
In-Reply-To: <579787@nixpkgs.nixlore.dev>
References: <579787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579787/commits/cd81434678a48dd9d8a21c85d3f3553353c09009
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 7cdd85f2ee9b..04fa7b909147 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   withNativeTls ? true,
   stdenv,
+  oniguruma,
   openssl,
   versionCheckHook,
   nix-update-script,
@@ -31,7 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals (withNativeTls && !stdenv.hostPlatform.isDarwin) [ openssl ];
+  buildInputs = [
+    oniguruma
+  ]
+  ++ lib.optionals (withNativeTls && !stdenv.hostPlatform.isDarwin) [ openssl ];
 
   env = {
     # Get openssl-sys to use pkg-config
