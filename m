From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/55] secretspec: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:02 +0000
Message-ID: <582104.patch.547312ed375f@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/547312ed375fb34f189e2e663db9a76458b78902
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretspec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index cd46e39add27..bb0c37bdeb57 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -28,12 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gitMinimal
     jq
     sops
+    cacert
   ];
 
   preCheck = ''
     export HOME="$TMPDIR"
     export NO_COLOR=1
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
   '';
 
   # A test binds to localhost, which requires an explicit Darwin sandbox exception.
