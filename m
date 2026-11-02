From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/55] evcc: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:44 +0000
Message-ID: <582104.patch.1b6039db8eab@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/1b6039db8eab3a7bff33d84621f3891f051d1935
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index e5e83cb3d204..fca71a3b6bbf 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -46,6 +46,7 @@ buildGo127Module rec {
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
+    cacert
   ];
 
   overrideModAttrs = _: {
@@ -75,7 +76,6 @@ buildGo127Module rec {
 
   preBuild = ''
     export PATH="$PWD/node_modules/.bin:$PATH"
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
     make ui
   '';
 
