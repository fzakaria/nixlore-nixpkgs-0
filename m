From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] postgresql_13: 13.22 -> 13.23
Date: Tue, 11 Nov 2025 11:56:21 +0000
Message-ID: <460644.patch.01258c1162ab@nixpkgs.nixlore.dev>
In-Reply-To: <460644@nixpkgs.nixlore.dev>
References: <460644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460644/commits/01258c1162aba93cb7e7be0d10cfa495d1f97ec6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/89df812eb890814b105d871185935b580478e660/doc/src/sgml/release-13.sgml

Fixes:
CVE-2025-12817
CVE-2025-12818
---
 pkgs/servers/sql/postgresql/13.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/13.nix b/pkgs/servers/sql/postgresql/13.nix
index 53aa3ea5e44e..7be01f723e00 100644
--- a/pkgs/servers/sql/postgresql/13.nix
+++ b/pkgs/servers/sql/postgresql/13.nix
@@ -1,7 +1,9 @@
 import ./generic.nix {
-  version = "13.22";
-  rev = "refs/tags/REL_13_22";
-  hash = "sha256-6zHA+WU1FroUbGJcTAeEbPKBVQY7SKpT5+Kxe9ZhtoM=";
+  version = "13.23";
+  # TODO: Move back to tag, when they appear upstream:
+  # rev = "refs/tags/REL_13_23";
+  rev = "89df812eb890814b105d871185935b580478e660";
+  hash = "sha256-GSIHFSt2wzaI3HkA3yX/gZZF+LKwODHYislagdhQjmE=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql13/disable-test-collate.icu.utf8.patch?id=69faa146ec9fff3b981511068f17f9e629d4688b";
