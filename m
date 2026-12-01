From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] perlPackages.TestTaint: init at 1.08
Date: Tue, 01 Dec 2026 10:43:50 +0000
Message-ID: <596052.patch.250317eef3cb@nixpkgs.nixlore.dev>
In-Reply-To: <596052@nixpkgs.nixlore.dev>
References: <596052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596052/commits/250317eef3cb55a7bfac58824ef5106ea3d1e322
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..dea5f5bf8ff9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35799,6 +35799,28 @@ with self;
     };
   };
 
+  TestTaint = buildPerlPackage {
+    pname = "Test-Taint";
+    version = "1.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/Test-Taint-1.08.tar.gz";
+      hash = "sha256-XVlNQlc1LJN4UCTGOqCntz2RLOypYRzZdc6DqrAhqX0=";
+    };
+    checkInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      description = "Checks for taintedness of variables";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   TestTempDirTiny = buildPerlPackage {
     pname = "Test-TempDir-Tiny";
     version = "0.018";
