From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etesync-dav: fix web UI and do_POST for Radicale >= 3.6.0
Date: Sun, 15 Mar 2026 20:13:40 +0000
Message-ID: <500192.patch.6b6274053ceb@nixpkgs.nixlore.dev>
In-Reply-To: <500192@nixpkgs.nixlore.dev>
References: <500192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500192/commits/6b6274053cebf751f64d07a931c13a1db631fb92
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Radicale 3.6.0 added remote_host and remote_useragent positional
arguments to all do_* methods. MyApplication.do_POST and Web.get/post
must accept and forward these extra arguments.

Proposed for upstreaming in https://github.com/etesync/etesync-dav/pull/365
---
 .../et/etesync-dav/radicale-3-6-compat.patch  | 33 +++++++++++++++++--
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etesync-dav/radicale-3-6-compat.patch b/pkgs/by-name/et/etesync-dav/radicale-3-6-compat.patch
index 9e0270700c36..7cf0df7611f5 100644
--- a/pkgs/by-name/et/etesync-dav/radicale-3-6-compat.patch
+++ b/pkgs/by-name/et/etesync-dav/radicale-3-6-compat.patch
@@ -49,7 +49,7 @@ index 1ccc6dd..0f68561 100644
      def delete(self, href=None):
          """Delete an item.
 diff --git a/etesync_dav/radicale/web.py b/etesync_dav/radicale/web.py
-index 869624f..6b4c515 100644
+index 869624f..ff335a7 100644
 --- a/etesync_dav/radicale/web.py
 +++ b/etesync_dav/radicale/web.py
 @@ -12,6 +12,8 @@
@@ -61,7 +61,7 @@ index 869624f..6b4c515 100644
  from radicale import web
  
  from etesync_dav.mac_helpers import has_ssl
-@@ -31,6 +33,8 @@ class Web(web.BaseWeb):
+@@ -31,8 +33,10 @@ class Web(web.BaseWeb):
              environ["wsgi.url_scheme"] = "https"
          body = list(app(environ, start_response))[0]
          ret_response.append(body)
@@ -69,4 +69,31 @@ index 869624f..6b4c515 100644
 +            ret_response.append(None)  # xml_request field
          return tuple(ret_response)
  
-     def get(self, environ, base_prefix, path, user):
+-    def get(self, environ, base_prefix, path, user):
++    def get(self, environ, base_prefix, path, user, *args, **kwargs):
+         return self._call(environ, base_prefix, path, user)
+ 
+-    def post(self, environ, base_prefix, path, user):
++    def post(self, environ, base_prefix, path, user, *args, **kwargs):
+         return self._call(environ, base_prefix, path, user)
+diff --git a/etesync_dav/radicale_main/server.py b/etesync_dav/radicale_main/server.py
+index b593661..a258f7d 100644
+--- a/etesync_dav/radicale_main/server.py
++++ b/etesync_dav/radicale_main/server.py
+@@ -53,12 +53,12 @@ elif os.name == "nt":
+ 
+ 
+ class MyApplication(Application):
+-    def do_POST(self, environ, base_prefix, path, user):
++    def do_POST(self, environ, base_prefix, path, user, *args, **kwargs):
+         """Manage POST request."""
+         # Dispatch .web URL to web module
+         if path == "/.web" or path.startswith("/.web/"):
+-            return self._web.post(environ, base_prefix, path, user)
++            return self._web.post(environ, base_prefix, path, user, *args, **kwargs)
+ 
+-        return super().do_POST(environ, base_prefix, path, user)
++        return super().do_POST(environ, base_prefix, path, user, *args, **kwargs)
+ 
+ 
+ def format_address(address):
