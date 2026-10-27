From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xh: use system `aws-lc`
Date: Tue, 27 Oct 2026 20:49:46 +0000
Message-ID: <579787.patch.3a8d50047815@nixpkgs.nixlore.dev>
In-Reply-To: <579787@nixpkgs.nixlore.dev>
References: <579787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579787/commits/3a8d50047815e0b0f18d3dd83567a8c1bf64c594
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 04fa7b909147..1f99929870ec 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   withNativeTls ? true,
   stdenv,
+  aws-lc,
   oniguruma,
   openssl,
   versionCheckHook,
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     oniguruma
   ]
   ++ lib.optionals (withNativeTls && !stdenv.hostPlatform.isDarwin) [ openssl ];
