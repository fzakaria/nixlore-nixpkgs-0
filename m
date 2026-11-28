From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.SemVer: init at 0.10.0
Date: Sat, 28 Nov 2026 00:40:18 +0000
Message-ID: <594406.patch.7a20ec8d08ee@nixpkgs.nixlore.dev>
In-Reply-To: <594406@nixpkgs.nixlore.dev>
References: <594406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594406/commits/7a20ec8d08eeb19f902bce4f152ca900b9869223
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..494250ad5898 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30823,6 +30823,27 @@ with self;
     };
   };
 
+  SemVer = buildPerlModule {
+    pname = "SemVer";
+    version = "0.10.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DW/DWHEELER/SemVer-v0.10.0.tar.gz";
+      hash = "sha256-jAriCFuniobqefYl5+UcotGs4SfPiM28UkPRudFTEBY=";
+    };
+    buildInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    meta = {
+      description = "Use semantic version numbers";
+      homepage = "https://metacpan.org/dist/SemVer";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   SerealDecoder = buildPerlPackage {
     pname = "Sereal-Decoder";
     version = "5.006";
