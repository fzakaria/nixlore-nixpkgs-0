From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] perlPackages.MooseXNonMoose: 0.26 -> 0.27
Date: Mon, 02 Mar 2026 09:01:53 +0000
Message-ID: <495754.patch.f85f0d10d1c4@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f85f0d10d1c4153ccbad9f670d8448a04f19b1cb
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 063183a79250..7a5b3c152bda 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24418,15 +24418,19 @@ with self;
 
   MooseXNonMoose = buildPerlPackage {
     pname = "MooseX-NonMoose";
-    version = "0.26";
+    version = "0.27";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-NonMoose-0.26.tar.gz";
-      hash = "sha256-y75S7PFgOCMfvX8sxrzhZqNWnIyzlq6A7EUXwuCNqn0=";
+      url = "mirror://cpan/authors/id/P/PL/PLICEASE/MooseX-NonMoose-0.27.tar.gz";
+      hash = "sha256-b8eJO0en24EqPB/ou5DZwjUUPGk3JR5XDie9vQ2ETs4=";
     };
-    buildInputs = [ TestFatal ];
+    buildInputs = [
+      Moose
+      TestFatal
+    ];
     propagatedBuildInputs = [
-      ListMoreUtils
+      ModuleRuntime
       Moose
+      TryTiny
     ];
     meta = {
       description = "Easy subclassing of non-Moose classes";
