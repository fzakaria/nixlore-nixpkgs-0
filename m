From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] AppFatPackerSimple
Date: Tue, 30 Sep 2025 01:13:17 +0000
Message-ID: <447359.patch.81d3ef31613b@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/81d3ef31613b6790ff595119e6e5e6ff0d62ff03
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8b872186eb5e..25a576d59a5f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1175,6 +1175,33 @@ with self;
     };
   };
 
+  AppFatPackerSimple = buildPerlModule {
+      pname = "App-FatPacker-Simple";
+      version = "0.20";
+      src = pkgs.fetchurl {
+        url = "mirror://cpan/authors/id/S/SK/SKAJI/${pname}-${version}.tar.gz";
+        sha256 = "sha256-nkSy/gno2PxT5aA3UWCRK0Dnn9fIdcCOtQvoGUZocSo=";
+      };
+      buildInputs = [ 
+        JSON
+        ModuleBuildTiny
+        pkgs.gnumake
+        ClonePP
+        PPI
+        TestLeakTrace
+      ];
+      propagatedBuildInputs = [
+        AppFatPacker
+        YAMLPP
+        JSONPP
+        Mouse
+        MouseXTypes
+        MouseXGetopt
+        DistributionMetadata
+      ];
+    };
+  };
+
   Appcpanminus = buildPerlPackage {
     pname = "App-cpanminus";
     version = "1.7047";
@@ -10959,7 +10986,7 @@ with self;
     };
   };
 
-  DistributionMetadata = basePerlPackages.buildPerlModule rec {
+  DistributionMetadata = buildPerlModule {
     pname = "Distribution-Metadata";
     version = "0.10";
     src = pkgs.fetchurl {
