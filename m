From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Perl::Strip
Date: Tue, 30 Sep 2025 01:13:15 +0000
Message-ID: <447359.patch.009553d2d67c@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/009553d2d67cec9c84951ed6c311ceaf19a9af50
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e380e032a556..e394acc31093 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -29068,6 +29068,27 @@ with self;
     };
   };
 
+  PerlStrip = buildPerlPackage {
+    pname = "Perl-Strip";
+    version = "1.2";
+    src = pkgs.fetchurl {
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/${pname}-${version}.tar.gz";
+      sha256 = "sha256-PI7buDcjZwzD/RIEFVUW+a18N2nzPnnan4xlxQItixo=";
+    };
+    buildInputs = [ 
+      ModuleBuildTiny
+      PPI
+      ];
+      propagatedBuildInputs = [
+        commonsense
+      ];
+      meta = {
+        description = "Perl::Strip - reduce file size by stripping whitespace, comments, pod etc";
+        mainProgram = "perlstrip";
+      };
+    
+  };
+
   PerlVersion = buildPerlPackage {
     pname = "Perl-Version";
     version = "1.013";
