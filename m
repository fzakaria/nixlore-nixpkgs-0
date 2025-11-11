From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresql_14: 14.19 -> 14.20
Date: Tue, 11 Nov 2025 11:56:22 +0000
Message-ID: <460644.patch.88fd06566cd4@nixpkgs.nixlore.dev>
In-Reply-To: <460644@nixpkgs.nixlore.dev>
References: <460644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460644/commits/88fd06566cd47d1d52ab86e7adecab91e06c8c56
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/9ad034be354da9af1cea76836a9e576c110d1ff3/doc/src/sgml/release-14.sgml

Fixes:
CVE-2025-12817
CVE-2025-12818
---
 pkgs/servers/sql/postgresql/14.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index e0b6deadab98..09262f8be453 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,9 @@
 import ./generic.nix {
-  version = "14.19";
-  rev = "refs/tags/REL_14_19";
-  hash = "sha256-z8MEeLae4W4YqGBNcPtKnUENxnixugnv5Q6r+LW4uu8=";
+  version = "14.20";
+  # TODO: Move back to tag, when they appear upstream:
+  # rev = "refs/tags/REL_14_20";
+  rev = "9ad034be354da9af1cea76836a9e576c110d1ff3";
+  hash = "sha256-5wWuS78yn1p+ZjlUy5jCf1mLq78D3iI7mWPBVTd1Ufk=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
