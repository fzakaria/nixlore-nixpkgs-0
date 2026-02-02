From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apacheHttpd: add support for sd_notify
Date: Mon, 02 Feb 2026 02:20:18 +0000
Message-ID: <486129.patch.e5ca8bf60a48@nixpkgs.nixlore.dev>
In-Reply-To: <486129@nixpkgs.nixlore.dev>
References: <486129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486129/commits/e5ca8bf60a4836ebf9cd9fa3be028d25df4c9e8a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-httpd/2.4.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 5228b019dbc3..43f3cd60b7e7 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -32,6 +32,8 @@
   brotli,
   luaSupport ? false,
   lua5,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation rec {
@@ -83,7 +85,8 @@ stdenv.mkDerivation rec {
   ++ lib.optional luaSupport lua5
   ++ lib.optional libxml2Support libxml2
   ++ lib.optional http2Support nghttp2
-  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
+  ++ lib.optional systemdSupport systemdLibs;
 
   postPatch = ''
     sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
@@ -117,6 +120,7 @@ stdenv.mkDerivation rec {
     (lib.withFeatureAs libxml2Support "libxml2" "${libxml2.dev}/include/libxml2")
     (lib.enableFeature brotliSupport "brotli")
     (lib.enableFeature http2Support "http2")
+    (lib.enableFeature systemdSupport "systemd")
     (lib.enableFeature luaSupport "lua")
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
