From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/50] perlPackages.AlgorithmCombinatorics: init at 0.27
Date: Fri, 08 Aug 2025 17:24:09 +0000
Message-ID: <432054.patch.a5f6f003083e@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a5f6f003083e039f7956ef127e25d898dd1e193a
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d146c2222808..209032960679 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -258,6 +258,32 @@ with self;
     };
   };
 
+  AlgorithmCombinatorics = buildPerlPackage {
+    pname = "Algorithm-Combinatorics";
+    version = "0.27";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/F/FX/FXN/Algorithm-Combinatorics-0.27.tar.gz";
+      hash = "sha256-g3jaOezbN9XMicwTCjsTU/111Wx2kJBWc0c/5MJc0TI=";
+    };
+    buildInputs = [
+      ExtUtilsMakeMaker
+    ];
+    propagatedBuildInputs = [
+      ScalarListUtils
+    ];
+    checkInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    meta = {
+      description = "Efficient generation of combinatorial sequences";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   AlgorithmDiff = buildPerlPackage {
     pname = "Algorithm-Diff";
     version = "1.1903";
