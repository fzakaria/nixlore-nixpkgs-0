From: "Nelson Vides" <videsnelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add missing types from the referenced compression configs
Date: Wed, 29 Jul 2026 09:57:17 +0000
Message-ID: <547038.patch.e03c04e68991@nixpkgs.nixlore.dev>
In-Reply-To: <547038@nixpkgs.nixlore.dev>
References: <547038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547038/commits/e03c04e68991ab3cf9dc344ae86cf970445fecd9
X-GitHub-Login: NelsonVides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

compressMimeTypes documents itself as being taken from the ngx_brotli sample
configuration and h5bp/server-configs-nginx, but had drifted from both.

Most notably "application/rss+xml" was missing while "application/x-rss+xml"
(the older, non-standard spelling) was present, so RSS feeds served from a
".rss" file went out uncompressed. Both referenced configs list it, and it is
what the default mailcap mime.types database maps ".rss" to.

Also add the remaining types those references recommend and we did not carry:

  application/vnd.api+json      (ngx_brotli)
  application/x-javascript      (both)
  text/x-cross-domain-policy    (h5bp)

plus "image/x-icon" and "image/x-ms-bmp", which nginx's own conf/mime.types
maps ".ico" and ".bmp" to. Those matter when services.nginx.defaultMimeTypes
points at nginx's database instead of mailcap, as its own example suggests.

Superseded aliases the references still list (font/eot, font/opentype,
font/truetype, application/x-font-*, image/x-win-bitmap) are deliberately left
out: no mime.types database we ship maps to them, and the registered
equivalents are already covered.

The new nginx-compression test serves one file per extension that the default
mime.types database maps to a type recommendedGzipSettings is expected to
compress, and asserts every response comes back gzipped. The type mapping
itself is deliberately not pinned, so the test only fails when a type nginx
actually serves is missing from compressMimeTypes -- which is how ".rss"
slipped through. It also asserts already-compressed formats are served
verbatim.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../services/web-servers/nginx/default.nix    |  6 ++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nginx-compression.nix             | 80 +++++++++++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 nixos/tests/nginx-compression.nix

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index afe84550cacc..bf6404ff935c 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -48,8 +48,11 @@ let
     "application/ld+json"
     "application/manifest+json"
     "application/rdf+xml"
+    "application/rss+xml" # What the default (mailcap) mime.types maps ".rss" to
+    "application/vnd.api+json"
     "application/vnd.ms-fontobject"
     "application/wasm"
+    "application/x-javascript" # Legacy alias of "application/javascript", still emitted by some upstreams
     "application/x-rss+xml"
     "application/x-web-app-manifest+json"
     "application/xhtml+xml"
@@ -61,6 +64,8 @@ let
     "image/bmp"
     "image/svg+xml"
     "image/vnd.microsoft.icon"
+    "image/x-icon" # What nginx's own mime.types maps ".ico" to, see services.nginx.defaultMimeTypes
+    "image/x-ms-bmp" # What nginx's own mime.types maps ".bmp" to, see services.nginx.defaultMimeTypes
     "text/cache-manifest"
     "text/calendar"
     "text/css"
@@ -72,6 +77,7 @@ let
     "text/vnd.rim.location.xloc"
     "text/vtt"
     "text/x-component"
+    "text/x-cross-domain-policy"
     "text/xml"
   ];
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 39cce5f85bb5..44d95e4fb1ba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1183,6 +1183,7 @@ in
   nghttpx = runTest ./nghttpx.nix;
   nginx = runTest ./nginx.nix;
   nginx-auth = runTest ./nginx-auth.nix;
+  nginx-compression = runTest ./nginx-compression.nix;
   nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = runTest ./nginx-etag-compression.nix;
   nginx-globalredirect = runTest ./nginx-globalredirect.nix;
diff --git a/nixos/tests/nginx-compression.nix b/nixos/tests/nginx-compression.nix
new file mode 100644
index 000000000000..e5a412d2b4a5
--- /dev/null
+++ b/nixos/tests/nginx-compression.nix
@@ -0,0 +1,80 @@
+{ lib, ... }:
+let
+  # defaultMimeTypes holds file extensions, selected by the property that nginx's mime.types maps
+  # each one to a MIME type that gzip ought to cover. The test doesn't assert a specific
+  # Content-Type but the actual file extension, so that if requesting test.rss, nginx already knows
+  # this will have Content-Type: application/rss+xml and the test will check it is gzipped, without
+  # hardcoding the content type.
+  compressible = [
+    "atom"
+    "bmp"
+    "css"
+    "eot"
+    "html"
+    "ico"
+    "js"
+    "json"
+    "rss"
+    "svg"
+    "txt"
+    "wasm"
+    "xhtml"
+    "xml"
+  ];
+
+  # Formats that are already compressed and must be served verbatim.
+  incompressible = [
+    "jpg"
+    "png"
+    "zip"
+  ];
+in
+{
+  name = "nginx-compression";
+
+  containers.machine =
+    { pkgs, ... }:
+    {
+      services.nginx = {
+        enable = true;
+        recommendedGzipSettings = true;
+        virtualHosts.default.root = pkgs.runCommandLocal "nginx-compression-testdir" { } ''
+          mkdir "$out"
+          for ext in ${lib.concatStringsSep " " (compressible ++ incompressible)}; do
+            # Well past gzip_min_length, and trivially compressible.
+            printf 'the quick brown fox jumps over the lazy dog\n%.0s' {1..32} > "$out/test.$ext"
+          done
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("nginx")
+    machine.wait_for_open_port(80)
+
+    def probe(ext):
+        out = machine.succeed(
+            "curl -sSf -o /dev/null -H 'Accept-Encoding: gzip' "
+            "-w '%{content_type}|%header{content-encoding}' "
+            f"http://127.0.0.1/test.{ext}"
+        )
+        content_type, _, encoding = out.partition("|")
+        return content_type.strip(), encoding.strip()
+
+    with subtest("compressible types are gzipped"):
+        for ext in ${builtins.toJSON compressible}:
+            content_type, encoding = probe(ext)
+            assert encoding == "gzip", (
+                f".{ext} is served as {content_type} but came back uncompressed "
+                f"(content-encoding: {encoding}); is that type in compressMimeTypes?"
+            )
+
+    with subtest("already compressed types are served verbatim"):
+        for ext in ${builtins.toJSON incompressible}:
+            content_type, encoding = probe(ext)
+            assert encoding == "", (
+                f".{ext} is served as {content_type} and should not be recompressed, "
+                f"but content-encoding was {encoding}"
+            )
+  '';
+}
