From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Distribution::Metadata
Date: Tue, 30 Sep 2025 01:13:16 +0000
Message-ID: <447359.patch.b7197df8aad9@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/b7197df8aad93bffc355b9ba4338152e58e78f6e
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e394acc31093..8b872186eb5e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10959,6 +10959,30 @@ with self;
     };
   };
 
+  DistributionMetadata = basePerlPackages.buildPerlModule rec {
+    pname = "Distribution-Metadata";
+    version = "0.10";
+    src = pkgs.fetchurl {
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/${pname}-${version}.tar.gz";
+      sha256 = "sha256-uynMfh26OQphJnYfB9BwQ27fqinrjpBwMCOwXzET6nE=";  
+    };
+    buildInputs = [ 
+      ModuleBuildTiny
+    ];
+    propagatedBuildInputs = [
+      CPANDistnameInfo
+      JSON
+      PerlStrip
+    ];
+    meta = {
+      description = "Distribution::Metadata - gather distribution metadata in local";
+      homepage = "https://metacpan.org/pod/Distribution::Metadata";
+      license = with lib.licenses; [
+        perl_5
+      ];
+    };
+  };
+
   DistZilla = buildPerlPackage {
     pname = "Dist-Zilla";
     version = "6.030";
