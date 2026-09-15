From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] perlPackages.HTMLFormHandler: 0.40068 -> 0.410002
Date: Tue, 15 Sep 2026 02:57:25 +0000
Message-ID: <563418.patch.9ffd40254c14@nixpkgs.nixlore.dev>
In-Reply-To: <563418@nixpkgs.nixlore.dev>
References: <563418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563418/commits/9ffd40254c14f0a08bf49eb4ff07527dfa948684
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-4993, CVE-2026-19872, CVE-2026-85484,
CVE-2026-85485 and CVE-2026-85630.

Assisted-by: Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2deba4065187..513345a5512c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16215,19 +16215,18 @@ with self;
 
   HTMLFormHandler = buildPerlPackage {
     pname = "HTML-FormHandler";
-    version = "0.40068";
+    version = "0.410002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GS/GSHANK/HTML-FormHandler-0.40068.tar.gz";
-      hash = "sha256-63t43aMSV1LMi8wDltOXf70o2jPS1ExQQq1tNdbN6Cc=";
+      url = "mirror://cpan/authors/id/A/AB/ABRAXXA/HTML-FormHandler-0.410002.tar.gz";
+      hash = "sha256-wT3n5PLDmV5QR1xilSm2VM+eLGJ73WLifqSMfG1jqeU=";
     };
-    # a single test is failing on perl 5.20
-    doCheck = false;
     buildInputs = [
       FileShareDirInstall
       PadWalker
       TestDifferences
       TestException
       TestMemoryCycle
+      TestNeeds
       TestWarn
     ];
     propagatedBuildInputs = [
