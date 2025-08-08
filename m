From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/50] perlPackages.TestAPI: init at 0.010
Date: Fri, 08 Aug 2025 17:24:19 +0000
Message-ID: <432054.patch.06b3fce78a43@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/06b3fce78a43153d7954cc7acb0375a30e0eb529
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 28d136cb6a1d..38a419427fa8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33956,6 +33956,26 @@ with self;
     };
   };
 
+  TestAPI = buildPerlPackage {
+    pname = "Test-API";
+    version = "0.010";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Test-API-0.010.tar.gz";
+      hash = "sha256-fmA08OspMU0x0zVIKBBqzidF8hYM08FEOim2j1PKIxM=";
+    };
+    checkInputs = [
+      ExtUtilsMakeMaker
+      PathTools
+    ];
+    meta = {
+      description = "Test a list of subroutines provided by a module";
+      homepage = "https://github.com/dagolden/Test-API";
+      license = with lib.licenses; [
+        asl20
+      ];
+    };
+  };
+
   TestAssert = buildPerlModule {
     pname = "Test-Assert";
     version = "0.0504";
