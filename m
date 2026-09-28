From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/57] perlPackages.CatalystPluginStaticSimple: 0.37 -> 0.38
Date: Mon, 28 Sep 2026 16:19:06 +0000
Message-ID: <567931.patch.824ca0e7c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <567931@nixpkgs.nixlore.dev>
References: <567931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567931/commits/824ca0e7c5c74109f841bf6a9d31e9630bbccc3a
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-15743.

Refreshes the existing ETag patch for 0.38.

Assisted-by: Codex (GPT-6)
(cherry picked from commit 8d26ff3a4025049a87bcb52fd7eba3e879e0cea0)
---
 .../catalyst-plugin-static-simple-etag.patch  | 27 ++++---------------
 pkgs/top-level/perl-packages.nix              | 15 ++++++++---
 2 files changed, 16 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/perl-modules/catalyst-plugin-static-simple-etag.patch b/pkgs/development/perl-modules/catalyst-plugin-static-simple-etag.patch
index 06207a8b7334..31b21f5cb768 100644
--- a/pkgs/development/perl-modules/catalyst-plugin-static-simple-etag.patch
+++ b/pkgs/development/perl-modules/catalyst-plugin-static-simple-etag.patch
@@ -1,36 +1,19 @@
 Send an ETag header, and honour the If-None-Match request header
 
-diff -ru -x '*~' Catalyst-Plugin-Static-Simple-0.30-orig/lib/Catalyst/Plugin/Static/Simple.pm Catalyst-Plugin-Static-Simple-0.30/lib/Catalyst/Plugin/Static/Simple.pm
---- Catalyst-Plugin-Static-Simple-0.30-orig/lib/Catalyst/Plugin/Static/Simple.pm	2012-05-04 18:49:30.000000000 +0200
-+++ Catalyst-Plugin-Static-Simple-0.30/lib/Catalyst/Plugin/Static/Simple.pm	2013-02-25 22:57:18.667150181 +0100
-@@ -187,16 +187,27 @@
-     my $type      = $c->_ext_to_type( $full_path );
-     my $stat      = stat $full_path;
+--- a/lib/Catalyst/Plugin/Static/Simple.pm
++++ b/lib/Catalyst/Plugin/Static/Simple.pm
+@@ -223,6 +223,15 @@
  
--    $c->res->headers->content_type( $type );
--    $c->res->headers->content_length( $stat->size );
--    $c->res->headers->last_modified( $stat->mtime );
-     # Tell Firefox & friends its OK to cache, even over SSL:
--    $c->res->headers->header('Cache-control' => 'public');
-+    #$c->res->headers->header('Cache-control' => 'public');
-+
-+    $c->res->headers->last_modified( $stat->mtime );
-     # Optionally, set a fixed expiry time:
-     if ($config->{expires}) {
-         $c->res->headers->expires(time() + $config->{expires});
-     }
+     $c->res->headers->header('Cache-Control' => $cache_control);
  
 +    if ($config->{send_etag}) {
-+        my $etag = '"' . $stat->mtime . '-' . $stat->ino . '-'. $stat->size . '"';
++        my $etag = '"' . $stat->mtime . '-' . $stat->ino . '-' . $stat->size . '"';
 +        $c->res->headers->header('ETag' => $etag);
 +        if (($c->req->header('If-None-Match') // "") eq $etag) {
 +            $c->res->status(304);
 +            return 1;
 +        }
 +    }
-+
-+    $c->res->headers->content_type( $type );
-+    $c->res->headers->content_length( $stat->size );
 +
      my $fh = IO::File->new( $full_path, 'r' );
      if ( defined $fh ) {
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3ffa626191e6..cf165c7b161a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4108,12 +4108,19 @@ with self;
 
   CatalystPluginStaticSimple = buildPerlPackage {
     pname = "Catalyst-Plugin-Static-Simple";
-    version = "0.37";
+    version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IL/ILMARI/Catalyst-Plugin-Static-Simple-0.37.tar.gz";
-      hash = "sha256-Wk2Fo1iM1Og/GwAlgUEufXG31X9mBW5dh6Nvk9icnnw=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Catalyst-Plugin-Static-Simple-0.38.tar.gz";
+      hash = "sha256-BOtn69x4cyf3fvLHOXar7Pk/mu/KCnGFIv6YuMpSOLA=";
     };
-    patches = [ ../development/perl-modules/catalyst-plugin-static-simple-etag.patch ];
+    patches = [
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/C/Catalyst-Plugin-Static-Simple/0.38/CVE-2026-15743-r1.patch";
+        hash = "sha256-dNJOz7X7i03kisrf+lhqAaL6lYeTlt1NJZnJWNM7bgQ=";
+      })
+      ../development/perl-modules/catalyst-plugin-static-simple-etag.patch
+    ];
+    postPatch = "rm -f lib/Catalyst/Plugin/Static/Simple.pm.orig";
     propagatedBuildInputs = [
       CatalystRuntime
       MIMETypes
