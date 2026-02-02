From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.ObjectDestroyer: init at 2.02
Date: Mon, 02 Feb 2026 10:56:57 +0000
Message-ID: <486235.patch.1116450c9572@nixpkgs.nixlore.dev>
In-Reply-To: <486235@nixpkgs.nixlore.dev>
References: <486235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486235/commits/1116450c9572078a0df51dd0e54755f23a750794
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index beb805a57588..cf102b8131e6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26520,6 +26520,26 @@ with self;
     };
   };
 
+  ObjectDestroyer = buildPerlPackage rec {
+    pname = "Object-Destroyer";
+    version = "2.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SI/SIMBABQUE/Object-Destroyer-${version}.tar.gz";
+      hash = "sha256-3BnVFtVuiYc9H3TSoCm+ixQ8zT1AinwcL+7angkVfYo=";
+    };
+    meta = {
+      description = "Make objects with circular references DESTROY normally";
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
   ObjectEvent = buildPerlPackage rec {
     pname = "Object-Event";
     version = "1.23";
