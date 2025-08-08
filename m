From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/50] perlPackages.namespacesweep: init at 0.006
Date: Fri, 08 Aug 2025 17:24:33 +0000
Message-ID: <432054.patch.a6849cfaa8b2@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a6849cfaa8b2845ac4af2eaf096945194bc7f995
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3ad2284347bc..8b7e1d31c1b7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25338,6 +25338,35 @@ with self;
     };
   };
 
+  namespacesweep = buildPerlPackage {
+    pname = "namespace-sweep";
+    version = "0.006";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/F/FR/FRIEDO/namespace-sweep-0.006.tar.gz";
+      hash = "sha256-3pnOkVqw+TeBWA40M9fcnCWFoniWJxc7KAxgMKwLGVM=";
+    };
+    propagatedBuildInputs = [
+      BHooksEndOfScope
+      PackageStash
+      ScalarListUtils
+      SubIdentify
+    ];
+    checkInputs = [
+      Moo
+      Moose
+      Mouse
+      SubName
+    ];
+    meta = {
+      description = "Sweep up imported subs in your classes";
+      homepage = "http://github.com/friedo/perl-namespace-sweep";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   NeovimExt = buildPerlPackage rec {
     pname = "Neovim-Ext";
     version = "0.06";
