From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/55] lldap: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:11 +0000
Message-ID: <582104.patch.eb5ee7e9d15f@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/eb5ee7e9d15f277bda1a2a448a000d59304c5333
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index 36b8a001853b..9c12a0fe4d4f 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -92,9 +92,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
           outputHashMode = "recursive";
           inherit (finalAttrs) src;
           nativeBuildInputs = [
+            cacert
             curl
           ];
-          env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
         }
         ''
           mkdir $out
