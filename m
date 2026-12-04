From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] perlPackages.TaintUtil: Init at 0.08
Date: Fri, 04 Dec 2026 11:34:41 +0000
Message-ID: <597471.patch.d4445ab81c20@nixpkgs.nixlore.dev>
In-Reply-To: <597471@nixpkgs.nixlore.dev>
References: <597471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597471/commits/d4445ab81c2022643d22751a49f055c3f4e751ec
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c09340044282ec993c1f2ddc3b41b74c0ceefd02)
---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3d70db47dc66..4e946ac923fc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35859,6 +35859,25 @@ with self;
     };
   };
 
+  TaintUtil = buildPerlPackage {
+    pname = "Taint-Util";
+    version = "0.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AV/AVAR/Taint-Util-0.08.tar.gz";
+      hash = "sha256-eAR8ZSN+5MokUb2LRJNtsJo0o5JQA+zPQlW81/3Zdow=";
+    };
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      homepage = "https://metacpan.org/pod/Taint::Util";
+      description = "Test for and flip the taint flag without regex matches or eval";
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
