From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] perlPackages.MooseXTypesLoadableClass: 0.015 -> 0.016
Date: Mon, 02 Mar 2026 09:01:57 +0000
Message-ID: <495754.patch.d5b681ca1fec@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/d5b681ca1fec9bd422bb6dfeed66a24b1150f916
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c21f9deb9374..dbf5139e3d08 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24863,16 +24863,23 @@ with self;
 
   MooseXTypesLoadableClass = buildPerlModule {
     pname = "MooseX-Types-LoadableClass";
-    version = "0.015";
+    version = "0.016";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-LoadableClass-0.015.tar.gz";
-      hash = "sha256-4DfTd4JT3PkpRkNXFbraDmRJwKKAj6P/MqllBk1aO/Q=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-LoadableClass-0.016.tar.gz";
+      hash = "sha256-8QW2m8tEzZhW7f1idT/1jDVRn/qW4Xz8nvML25iZTMw=";
     };
     buildInputs = [
+      ClassLoad
       ModuleBuildTiny
+      Moose
       TestFatal
+      namespaceclean
+    ];
+    propagatedBuildInputs = [
+      ModuleRuntime
+      MooseXTypes
+      namespaceautoclean
     ];
-    propagatedBuildInputs = [ MooseXTypes ];
     meta = {
       description = "ClassName type constraint with coercion to load the class";
       homepage = "https://github.com/moose/MooseX-Types-LoadableClass";
