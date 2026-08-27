From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.nginx: fix build
Date: Thu, 27 Aug 2026 17:36:03 +0000
Message-ID: <557113.patch.d5e4dedc1b09@nixpkgs.nixlore.dev>
In-Reply-To: <557113@nixpkgs.nixlore.dev>
References: <557113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557113/commits/d5e4dedc1b0996016da3bcdc2046a9fc08fe54aa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 362a0defe732..60afd3ea9cd8 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -107,6 +107,8 @@ stdenv.mkDerivation {
   ++ lib.optional withGeoIP geoip
   ++ lib.optional withImageFilter gd;
 
+  dontAddStaticConfigureFlags = true;
+
   configureFlags = [
     "--sbin-path=bin/nginx"
     "--with-http_ssl_module"
