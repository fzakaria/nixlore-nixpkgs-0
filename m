From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.DBIxSafe: init at 1.2.5
Date: Fri, 27 Nov 2026 11:49:41 +0000
Message-ID: <594069.patch.e5731064030f@nixpkgs.nixlore.dev>
In-Reply-To: <594069@nixpkgs.nixlore.dev>
References: <594069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594069/commits/e5731064030f5c75f5ad970a9cf6ba4fcf1a0f7d
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..32451366357d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10613,6 +10613,26 @@ with self;
     };
   };
 
+  DBIxSafe = buildPerlPackage {
+    pname = "DBIx-Safe";
+    version = "1.2.5";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TU/TURNSTEP/DBIx-Safe-1.2.5.tar.gz";
+      hash = "sha256-cyef2YsgA003Nd7mfiuJrGPVVEnDxk3Rp7oN8Q++Cs8=";
+    };
+    buildInputs = [ ModuleSignature ];
+    propagatedBuildInputs = [
+      DBDPg
+      DBI
+    ];
+    meta = {
+      homepage = "http://bucardo.org/dbix_safe/index.html";
+      description = "Safe wrapper to DBI interface";
+      license = lib.licenses.bsd2;
+      maintainers = with lib.maintainers; [ castorNova2 ];
+    };
+  };
+
   DBIxSearchBuilder = buildPerlPackage rec {
     pname = "DBIx-SearchBuilder";
     version = "1.85";
