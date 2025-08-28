From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets: init from pkgs.beets
Date: Thu, 28 Aug 2025 13:47:27 +0000
Message-ID: <437915.patch.736babeb84ec@nixpkgs.nixlore.dev>
In-Reply-To: <437915@nixpkgs.nixlore.dev>
References: <437915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437915/commits/736babeb84ec84ccef96c21d46d3f474b65a8f53
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5069116e472f..1e4256e7c5e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1801,11 +1801,9 @@ self: super: with self; {
 
   bech32 = callPackage ../development/python-modules/bech32 { };
 
-  beetcamp = callPackage ../development/python-modules/beetcamp {
-    beets = pkgs.beets.override {
-      python3Packages = self;
-    };
-  };
+  beetcamp = callPackage ../development/python-modules/beetcamp { };
+
+  beets = toPythonModule (pkgs.beets.override { python3Packages = self; });
 
   beewi-smartclim = callPackage ../development/python-modules/beewi-smartclim { };
 
