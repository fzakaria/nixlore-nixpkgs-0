From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/50] perlPackages.CompressLZ4: init at 0.25
Date: Fri, 08 Aug 2025 17:23:51 +0000
Message-ID: <432054.patch.bbe4680993be@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/bbe4680993be17951d13c58e684dc6fe62045d53
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3fbc73a42e25..f29d3b38b589 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5759,6 +5759,26 @@ with self;
     };
   };
 
+  CompressLZ4 = buildPerlPackage {
+    pname = "Compress-LZ4";
+    version = "0.25";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GR/GRAY/Compress-LZ4-0.25.tar.gz";
+      hash = "sha256-T0iFPsv5gUPN6gGbRVgLlTfEkp3W/BCdkNLw2kPdDog=";
+    };
+    buildInputs = [
+      TestSimple13
+    ];
+    meta = {
+      description = "Perl interface to the LZ4 (de)compressor";
+      homepage = "https://github.com/gray/compress-lz4";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CompressLZF = buildPerlPackage rec {
     pname = "Compress-LZF";
     version = "3.8";
