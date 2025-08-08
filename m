From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/50] perlPackages.CompressSnappy: init at 0.25
Date: Fri, 08 Aug 2025 17:23:52 +0000
Message-ID: <432054.patch.d32fc7a5e4c5@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/d32fc7a5e4c59cefb2f21fa6dec85815e8ec3d59
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f29d3b38b589..f25dfae6c205 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5873,6 +5873,27 @@ with self;
     };
   };
 
+  CompressSnappy = buildPerlPackage {
+    pname = "Compress-Snappy";
+    version = "0.25";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GR/GRAY/Compress-Snappy-0.25.tar.gz";
+      hash = "sha256-VElkjBSGEk8j5WHtsIbrrUDhsc1Q5jkl0qXuib6WhWE=";
+    };
+    buildInputs = [
+      TestSimple13
+      DevelChecklib
+    ];
+    meta = {
+      description = "Perl interface to Google's Snappy (de)compressor";
+      homepage = "http://github.com/gray/compress-snappy";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CompressUnLZMA = buildPerlPackage {
     pname = "Compress-unLZMA";
     version = "0.05";
