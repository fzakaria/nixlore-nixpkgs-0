From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] postgresql_15: 15,14 -> 15.15
Date: Tue, 11 Nov 2025 11:56:23 +0000
Message-ID: <460644.patch.534d73a49feb@nixpkgs.nixlore.dev>
In-Reply-To: <460644@nixpkgs.nixlore.dev>
References: <460644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460644/commits/534d73a49febcc48e80a8a6467024f1fd93fe140
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/32f38816779420502d4a311835d5fe939e9548a0/doc/src/sgml/release-15.sgml

Fixes:
CVE-2025-12817
CVE-2025-12818
---
 pkgs/servers/sql/postgresql/15.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index 6cb49891ad0d..11e4144564e8 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,9 @@
 import ./generic.nix {
-  version = "15.14";
-  rev = "refs/tags/REL_15_14";
-  hash = "sha256-KzN0gsEY6wFLqNYMxbTj2NH+4IWO0pplWP4XO/fqRLM=";
+  version = "15.15";
+  # TODO: Move back to tag, when they appear upstream:
+  # rev = "refs/tags/REL_15_15";
+  rev = "32f38816779420502d4a311835d5fe939e9548a0";
+  hash = "sha256-veGKXAvK+dNofBuSXsmCsPdXDJOC04+QV3HEr0XaE68=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql15/dont-use-locale-a-on-musl.patch?id=f424e934e6d076c4ae065ce45e734aa283eecb9c";
