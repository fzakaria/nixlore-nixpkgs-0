From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/50] perlPackages.GetoptSimple: init at 1.52
Date: Fri, 08 Aug 2025 17:24:17 +0000
Message-ID: <432054.patch.fab2f7a41767@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/fab2f7a41767f4b30a4b69cd8f4edd48eaebb36d
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f760cbf3b619..df396d93362d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15033,6 +15033,27 @@ with self;
     };
   };
 
+  GetoptSimple = buildPerlPackage {
+    pname = "Getopt-Simple";
+    version = "1.52";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RS/RSAVAGE/Getopt-Simple-1.52.tgz";
+      hash = "sha256-kq6lBCFxL8vDaibh1ghVqhANRGso1U/iSIoPo9Z3SLs=";
+    };
+    buildInputs = [
+      TestPod
+    ];
+    propagatedBuildInputs = [
+      GetoptLong
+    ];
+    meta = {
+      description = "Provide a simple wrapper around Getopt::Long";
+      license = with lib.licenses; [
+        artistic1
+      ];
+    };
+  };
+
   GetoptTabular = buildPerlPackage {
     pname = "Getopt-Tabular";
     version = "0.3";
