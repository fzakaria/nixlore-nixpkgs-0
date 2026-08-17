From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.NetOAuth: 0.28 -> 0.33
Date: Mon, 17 Aug 2026 19:21:37 +0000
Message-ID: <553691.patch.4222e966acff@nixpkgs.nixlore.dev>
In-Reply-To: <553691@nixpkgs.nixlore.dev>
References: <553691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553691/commits/4222e966acfffe88f0b650e6c7d50644568205cb
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-22376, CVE-2026-72887, CVE-2026-72888,
CVE-2026-72889 and CVE-2026-75589.

Version 0.33 requires callers that verify messages to configure
allowed_signature_methods.

Changelog: https://metacpan.org/dist/Net-OAuth/changes

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 doc/release-notes/rl-2611.section.md |  4 ++++
 pkgs/top-level/perl-packages.nix     | 11 +++++------
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 69b3b85269cb..760eaa5fc118 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -24,6 +24,10 @@
 
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
+- `perlPackages.NetOAuth` has been updated from 0.28 to 0.33.
+  Callers that verify messages must now set `allowed_signature_methods` per message or configure `@Net::OAuth::ALLOWED_SIGNATURE_METHODS`; `verify` otherwise throws an exception.
+  See the [upstream changelog](https://metacpan.org/dist/Net-OAuth/changes) for details.
+
 - []{#x86_64-darwin-26.11}
 
   Support for `x86_64-darwin` has been dropped, due to Apple’s deprecation of the platform and limited build infrastructure and developer time.
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 218e9132628f..863eca2df0a6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25993,19 +25993,18 @@ with self;
     };
   };
 
-  NetOAuth = buildPerlModule {
+  NetOAuth = buildPerlPackage {
     pname = "Net-OAuth";
-    version = "0.28";
+    version = "0.33";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KG/KGRENNAN/Net-OAuth-0.28.tar.gz";
-      hash = "sha256-e/wxnaCsV44Ali81o1DPUREKOjEwFtH9wwciAooikEw=";
+      url = "mirror://cpan/authors/id/R/RR/RRWO/Net-OAuth-0.33.tar.gz";
+      hash = "sha256-BqKQwTvBycKs7jOnkImzLzBHlkkl1OqZLrbBzD2N9sE=";
     };
     buildInputs = [ TestWarn ];
     propagatedBuildInputs = [
       ClassAccessor
       ClassDataInheritable
-      DigestHMAC
-      DigestSHA1
+      CryptSysRandom
       LWP
     ];
     meta = {
