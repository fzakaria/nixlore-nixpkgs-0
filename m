From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.SysFilesystem: init at 1.408
Date: Mon, 02 Feb 2026 10:56:58 +0000
Message-ID: <486235.patch.7310677b8820@nixpkgs.nixlore.dev>
In-Reply-To: <486235@nixpkgs.nixlore.dev>
References: <486235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486235/commits/7310677b8820a0c323791ac4b5868023d0f5f865
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cf102b8131e6..07edfcc94496 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -32379,6 +32379,27 @@ with self;
     };
   };
 
+  SysFilesystem = buildPerlPackage rec {
+    pname = "Sys-Filesystem";
+    version = "1.408";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/Sys-Filesystem-${version}.tar.gz";
+      hash = "sha256-V34RByuJfXGMI0GBpcBZ+NwEtl/ZVGXwsSkstjWXTZc=";
+    };
+    propagatedBuildInputs = [
+      ModulePluggable
+      ParamsUtil
+    ];
+    meta = {
+      description = "Retrieve list of filesystems and their properties";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        de11n
+        despsyched
+      ];
+    };
+  };
+
   SysMmap = buildPerlPackage {
     pname = "Sys-Mmap";
     version = "0.20";
