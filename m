From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/55] gaw: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:10 +0000
Message-ID: <582104.patch.22f9229120b4@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/22f9229120b4fdba0b25378cbe122e3874a6f940
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gaw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gaw/package.nix b/pkgs/by-name/ga/gaw/package.nix
index b259129bc24b..bf5ae29d923b 100644
--- a/pkgs/by-name/ga/gaw/package.nix
+++ b/pkgs/by-name/ga/gaw/package.nix
@@ -22,10 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
         FNAME = "gaw3-${finalAttrs.version}.tar.gz";
 
         nativeBuildInputs = [
+          cacert
           htmlq
           curl
         ];
-        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
