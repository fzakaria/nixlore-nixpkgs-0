From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/50] perlPackages.MooseXArrayRef: init at 0.005
Date: Fri, 08 Aug 2025 17:24:12 +0000
Message-ID: <432054.patch.0057e4f150bf@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/0057e4f150bf6b33ba8a3305c445dfcbf69c6671
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ef59ed0f69ba..348bff18b3a2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23706,6 +23706,26 @@ with self;
     };
   };
 
+  MooseXArrayRef = buildPerlPackage {
+    pname = "MooseX-ArrayRef";
+    version = "0.005";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooseX-ArrayRef-0.005.tar.gz";
+      hash = "sha256-jyGAq8vBEL7dkYLk6j54Ut8V85rkncPa3QILCB/86gg=";
+    };
+    propagatedBuildInputs = [
+      Moose
+    ];
+    meta = {
+      description = "Blessed arrayrefs with Moose";
+      homepage = "https://github.com/tobyink/p5-moosex-arrayref";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   MooseXStorageFormatJSONpm = buildPerlPackage {
     pname = "MooseX-Storage-Format-JSONpm";
     version = "0.093094";
