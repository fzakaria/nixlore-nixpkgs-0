From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] postgresql_16: 16.10 -> 16.11
Date: Tue, 11 Nov 2025 11:56:24 +0000
Message-ID: <460644.patch.1a270675e209@nixpkgs.nixlore.dev>
In-Reply-To: <460644@nixpkgs.nixlore.dev>
References: <460644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460644/commits/1a270675e209963dcb7f0af94a727d3b82ce1438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/d61dd817be70749d14e982a369e97fdda9d5cba6/doc/src/sgml/release-16.sgml

Fixes:
CVE-2025-12817
CVE-2025-12818
---
 pkgs/servers/sql/postgresql/16.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index c0b7498da49c..478c1dc234bd 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,9 @@
 import ./generic.nix {
-  version = "16.10";
-  rev = "refs/tags/REL_16_10";
-  hash = "sha256-1zG8+G/lNA1xm0hxLVEilIaI+25d4gfpqA2aCb4+taY=";
+  version = "16.11";
+  # TODO: Move back to tag, when they appear upstream:
+  # rev = "refs/tags/REL_16_11";
+  rev = "d61dd817be70749d14e982a369e97fdda9d5cba6";
+  hash = "sha256-hxv+N+OWqiXmFmsB+SSYGKQLBbHtNMnneHFvOtUz8z4=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql16/dont-use-locale-a-on-musl.patch?id=08a24be262339fd093e641860680944c3590238e";
