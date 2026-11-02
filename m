From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/55] wpsoffice-cn: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:15 +0000
Message-ID: <582104.patch.e503ca4a0a27@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/e503ca4a0a27741aadd05cfb523f00583dcc0b01
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-cn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index 2bbaf0c9733f..b9bbd89f7705 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -50,12 +50,12 @@ let
           outputHash = hash;
 
           nativeBuildInputs = [
+            cacert
             curl
             coreutils
           ];
 
           impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-          SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
         }
         ''
           readonly SECURITY_KEY="7f8faaaa468174dc1c9cd62e5f218a5b"
