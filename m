From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/50] perlPackages.matchsimpleXS: init at 0.002
Date: Fri, 08 Aug 2025 17:24:30 +0000
Message-ID: <432054.patch.7d4530ec6b44@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/7d4530ec6b44d7a7f4b338a4bded927cf1809690
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f9695a83efa8..dcd5d2286149 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20884,6 +20884,26 @@ with self;
     };
   };
 
+  matchsimpleXS = buildPerlPackage {
+    pname = "match-simple-XS";
+    version = "0.002";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/match-simple-XS-0.002.tar.gz";
+      hash = "sha256-WZc+SEnkb/hEhKvXT46/hfRvz6h2ewGDJp0ZB+NdHEE=";
+    };
+    checkInputs = [
+      TestFatal
+    ];
+    meta = {
+      description = "XS backend for match::simple";
+      homepage = "https://github.com/tobyink/p5-match-simple-xs";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   MathBase85 = buildPerlPackage {
     pname = "Math-Base85";
     version = "0.5";
