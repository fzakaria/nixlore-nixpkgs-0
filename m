From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb-7_0: disable --use-system-pcre2
Date: Tue, 16 Sep 2025 22:13:09 +0000
Message-ID: <443586.patch.196d1a5ce702@nixpkgs.nixlore.dev>
In-Reply-To: <443586@nixpkgs.nixlore.dev>
References: <443586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443586/commits/196d1a5ce7022897cb1751218135e5b9836704d3
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke with upgrade to pcre2-10.46
---
 pkgs/servers/nosql/mongodb/mongodb.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index b847dfc278df..985dbda33bdf 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -5,8 +5,6 @@
   buildPackages,
   boost,
   gperftools,
-  pcre2,
-  pcre-cpp,
   snappy,
   zlib,
   yaml-cpp,
@@ -49,6 +47,7 @@ let
 
   system-libraries = [
     "boost"
+    #pcre2 -- breaks on pcre2-10.46 with at least version 7.0.24
     "snappy"
     "yaml"
     "zlib"
@@ -57,13 +56,7 @@ let
     #"valgrind" -- mongodb only requires valgrind.h, which is vendored in the source.
     #"wiredtiger"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ "tcmalloc" ]
-  ++ lib.optionals (lib.versionOlder version "7.0") [
-    "pcre"
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "7.0") [
-    "pcre2"
-  ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ "tcmalloc" ];
   inherit (lib) systems subtractLists;
 
 in
@@ -92,8 +85,6 @@ stdenv.mkDerivation rec {
     yaml-cpp
     openssl
     openldap
-    pcre2
-    pcre-cpp
     sasl
     snappy
     zlib
