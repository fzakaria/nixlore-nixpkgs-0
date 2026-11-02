From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/55] wealthfolio-server: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:12 +0000
Message-ID: <582104.patch.900b28046edd@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/900b28046edd5865663443d1024a8e9c2d196a3e
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index a6e8de47fa90..aa7ed0f41e20 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -70,12 +70,10 @@ rustPlatform.buildRustPackage (
     buildAndTestSubdir = "apps/server";
     cargoHash = "sha256-zim5nmTBsxvZqU7iobPf5orM0MAJLoXq5rvNgeM8+LE=";
 
-    env = {
-      OPENSSL_NO_VENDOR = 1;
-      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-    };
+    env.OPENSSL_NO_VENDOR = 1;
 
     nativeBuildInputs = [
+      cacert
       makeWrapper
       pkg-config
     ];
