From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] perlPackages.TaintUtil: Init at 0.08
Date: Tue, 01 Dec 2026 10:43:51 +0000
Message-ID: <596052.patch.c09340044282@nixpkgs.nixlore.dev>
In-Reply-To: <596052@nixpkgs.nixlore.dev>
References: <596052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596052/commits/c09340044282ec993c1f2ddc3b41b74c0ceefd02
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dea5f5bf8ff9..6aef417fc904 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35821,6 +35821,25 @@ with self;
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
