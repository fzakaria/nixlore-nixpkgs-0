From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perlPackages.ConfigScoped: init at 0.22
Date: Mon, 02 Feb 2026 10:56:56 +0000
Message-ID: <486235.patch.e323ff0961b7@nixpkgs.nixlore.dev>
In-Reply-To: <486235@nixpkgs.nixlore.dev>
References: <486235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486235/commits/e323ff0961b73f69e6be5ab02085a35b041d2a6f
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1791abfe97d8..beb805a57588 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6135,6 +6135,30 @@ with self;
     };
   };
 
+  ConfigScoped = buildPerlModule rec {
+    pname = "Config-Scoped";
+    version = "0.22";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GA/GAISSMAI/Config-Scoped-${version}.tar.gz";
+      hash = "sha256-NQ2MdJJ2EwJNA0N0KPHs7bJ3Yq05PQ5yC3wDz6uBgSs=";
+    };
+    propagatedBuildInputs = [
+      Error
+      ParseRecDescent
+    ];
+    meta = {
+      description = "Feature-rich configuration file parser";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+      maintainers = with lib.maintainers; [
+        de11n
+        despsyched
+      ];
+    };
+  };
+
   ConfigStd = buildPerlModule {
     pname = "Config-Std";
     version = "0.903";
