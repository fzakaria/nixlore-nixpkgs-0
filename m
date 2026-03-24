From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.certbot-nginx: fix build
Date: Tue, 24 Mar 2026 02:29:42 +0000
Message-ID: <502902.patch.98dd86496b5b@nixpkgs.nixlore.dev>
In-Reply-To: <502902@nixpkgs.nixlore.dev>
References: <502902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502902/commits/98dd86496b5b74bc03e4d1bf900434cd33331578
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certbot-nginx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/certbot-nginx/default.nix b/pkgs/development/python-modules/certbot-nginx/default.nix
index 6acc31e5f782..e832f5e7ac09 100644
--- a/pkgs/development/python-modules/certbot-nginx/default.nix
+++ b/pkgs/development/python-modules/certbot-nginx/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
 
   pytestFlags = [
     "-pno:cacheprovider"
+    "-Wignore::DeprecationWarning"
   ];
 
   meta = certbot.meta // {
