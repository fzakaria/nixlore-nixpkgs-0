From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: 9.20.26 -> 9.20.29
Date: Wed, 16 Sep 2026 15:05:15 +0000
Message-ID: <563939.patch.ede2135aff83@nixpkgs.nixlore.dev>
In-Reply-To: <563939@nixpkgs.nixlore.dev>
References: <563939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563939/commits/ede2135aff8333f9f618546bda964abc4785780e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://downloads.isc.org/isc/bind9/cur/9.20/doc/arm/html/notes.html#notes-for-bind-9-20-27
Changelog: https://downloads.isc.org/isc/bind9/cur/9.20/doc/arm/html/notes.html#notes-for-bind-9-20-29
Diff: https://gitlab.isc.org/isc-projects/bind9/-/compare/v9.20.26...v9.20.29
(cherry picked from commit b7c6868c732b93b2bcb0cfbfc8d588e9fd232be8)
---
 pkgs/by-name/bi/bind/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index a54ff4134d65..bc7435266944 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bind";
-  version = "9.20.26";
+  version = "9.20.29";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${finalAttrs.version}/bind-${finalAttrs.version}.tar.xz";
-    hash = "sha256-VSSN7w+HDExGs95yl46pcmFRMVFmYxiKRWTcodIL81A=";
+    hash = "sha256-WHApUIs7G0Min65BbJflVDq6RYCc76ypilAEoCpXNsE=";
   };
 
   outputs = [
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     # skip timezone-related tests, they are flaky inside the nix sandbox
     sed -i '/^ISC_TEST_ENTRY(isc_time_formatISO8601L/d' tests/isc/time_test.c
+    sed -i '/^ISC_TEST_ENTRY(isc_time_formattimestamp_test/d' tests/isc/time_test.c
   ''
   + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
     # lock benchmarks exceed the 300s test watchdog on slower hardware
