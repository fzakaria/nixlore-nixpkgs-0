From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tengine: mark as vulnerable
Date: Tue, 04 Aug 2026 06:19:53 +0000
Message-ID: <549035.patch.489a9c07c7f7@nixpkgs.nixlore.dev>
In-Reply-To: <549035@nixpkgs.nixlore.dev>
References: <549035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549035/commits/489a9c07c7f7e820e213bba35109aad44b5e8835
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been dropped in 238c598440455653fdf3ff62a760b5df53f9d295.

The current version is over 3 years old. There are multiple serious CVEs.

Not-cherry-picked-because: dropping a package in a release branch would be inappropriate
---
 pkgs/servers/http/tengine/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
index 7ccd89fef7e0..af93cceb84bb 100644
--- a/pkgs/servers/http/tengine/default.nix
+++ b/pkgs/servers/http/tengine/default.nix
@@ -155,5 +155,15 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ izorkin ];
+    knownVulnerabilities = [
+      "CVE-2026-49975 - HPACK/QPACK header decompression bomb in HTTP/1, HTTP/2 and HTTP/3"
+      "CVE-2026-9256 - heap buffer overflow with overlapping captures in ngx_http_rewrite_module"
+      "CVE-2026-42945 - escaping issue and possible buffer overrun in ngx_http_rewrite_module"
+      "CVE-2026-42946 - buffer overread when parsing a split status line in ngx_http_scgi_module and ngx_http_uwsgi_module"
+      "CVE-2026-42934 - buffer overread in recode_from_utf8() of ngx_http_charset_module"
+      "CVE-2026-40701 - use-after-free in the OCSP resolver of ngx_http_ssl_module"
+      "CVE-2026-1642 - a premature plain text response from an SSL backend was parsed before the handshake"
+      "The current version is over 3 years old and contains serious vulnerabilities. It will be dropped in 26.11. Please consider switchiting to another webserver by updating or removing your `services.nginx.package` option."
+    ];
   };
 }
