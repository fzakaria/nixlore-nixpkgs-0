From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/55] wpsoffice: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:14 +0000
Message-ID: <582104.patch.fc5f3ff45891@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/fc5f3ff4589194ecfa14d153603dae3303e2f49e
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wpsoffice/package.nix b/pkgs/by-name/wp/wpsoffice/package.nix
index 84be82641de5..51a4d170dcfe 100644
--- a/pkgs/by-name/wp/wpsoffice/package.nix
+++ b/pkgs/by-name/wp/wpsoffice/package.nix
@@ -42,12 +42,12 @@ stdenv.mkDerivation rec {
         outputHash = hash;
 
         nativeBuildInputs = [
+          cacert
           curl
           coreutils
         ];
 
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
       }
       ''
         curl \
