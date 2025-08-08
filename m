From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/50] perlPackages.TestModern: init at 0.013
Date: Fri, 08 Aug 2025 17:24:20 +0000
Message-ID: <432054.patch.29906e582d0c@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/29906e582d0cc41757ebecaf22fe591fe87274a4
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 38a419427fa8..a665eb85aa9c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35083,6 +35083,42 @@ with self;
     };
   };
 
+  TestModern = buildPerlPackage {
+    pname = "Test-Modern";
+    version = "0.013";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Test-Modern-0.013.tar.gz";
+      hash = "sha256-Y+vAS3YcV0ihIQBtDiZypoNtOc+54LQt2oDIFh96EkY=";
+    };
+    propagatedBuildInputs = [
+      ExporterTiny
+      ImportInto
+      ModuleRuntime
+      TestAPI
+      TestDeep
+      TestFatal
+      TestLongString
+      TestPod
+      TestPodCoverage
+      TestVersion
+      TestWarnings
+      TryTiny
+    ];
+    checkInputs = [
+      LWP
+      Moose
+      namespaceclean
+    ];
+    meta = {
+      description = "Precision testing for modern perl";
+      homepage = "https://github.com/tobyink/p5-test-modern";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   TestMojibake = buildPerlPackage {
     pname = "Test-Mojibake";
     version = "1.3";
