From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] perlPackages.MooseXGetopt: 0.76 -> 0.78
Date: Mon, 02 Mar 2026 09:01:52 +0000
Message-ID: <495754.patch.3d4af7e2b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/3d4af7e2b9ce11bc3b462f3d146dea6baa223c1e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 09c7a1573d62..063183a79250 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24260,14 +24260,15 @@ with self;
 
   MooseXGetopt = buildPerlModule {
     pname = "MooseX-Getopt";
-    version = "0.76";
+    version = "0.78";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Getopt-0.76.tar.gz";
-      hash = "sha256-/4cxvSsd+DNH37av6coVwE0uzYsojleT0JXq+Va2sCg=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Getopt-0.78.tar.gz";
+      hash = "sha256-euiWIPOIJ9utIxOk5fc0BJlY9dYhK9Yqvby4rpNty8c=";
     };
     buildInputs = [
       ModuleBuildTiny
-      MooseXStrictConstructor
+      ModuleRuntime
+      Moose
       PathTiny
       TestDeep
       TestFatal
@@ -24277,7 +24278,10 @@ with self;
     ];
     propagatedBuildInputs = [
       GetoptLongDescriptive
+      Moose
       MooseXRoleParameterized
+      TryTiny
+      namespaceautoclean
     ];
     meta = {
       description = "Moose role for processing command line options";
