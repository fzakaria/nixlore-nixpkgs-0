From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/50] perlPackages.matchsimple: init at 0.012
Date: Fri, 08 Aug 2025 17:24:32 +0000
Message-ID: <432054.patch.ee2798ccd83d@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/ee2798ccd83d8749624e79bafbd9439a09ce59ce
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b58a526633c9..3ad2284347bc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20884,6 +20884,32 @@ with self;
     };
   };
 
+  matchsimple = buildPerlPackage {
+    pname = "match-simple";
+    version = "0.012";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/match-simple-0.012.tar.gz";
+      hash = "sha256-tzSan6km1QNHKZjR4LjDp/yuDtx84wraTudWzbJSo3w=";
+    };
+    propagatedBuildInputs = [
+      ExporterTiny
+      matchsimpleXS
+      ScalarListUtils
+      SubInfix
+    ];
+    checkInputs = [
+      TestFatal
+    ];
+    meta = {
+      description = "Simplified clone of smartmatch operator";
+      homepage = "https://github.com/tobyink/p5-match-simple";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   matchsimpleXS = buildPerlPackage {
     pname = "match-simple-XS";
     version = "0.002";
