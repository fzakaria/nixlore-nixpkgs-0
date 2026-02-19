From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nextcloud33: init at 33.0.0
Date: Thu, 19 Feb 2026 15:45:30 +0000
Message-ID: <492137.patch.1e427dce4420@nixpkgs.nixlore.dev>
In-Reply-To: <492137@nixpkgs.nixlore.dev>
References: <492137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492137/commits/1e427dce44208e2f6652c9f90924571d6e337f21
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix    | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 59d08dab8ef3..c9db8e6cf6e7 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -64,6 +64,12 @@ in
     packages = nextcloud32Packages;
   };
 
+  nextcloud33 = generic {
+    version = "33.0.0";
+    hash = "sha256-b3cwkCJpyHn58q1KoKInyxa1QI7kbwk/aL0yYz90Gr8=";
+    packages = nextcloud33Packages;
+  };
+
   # tip: get the sha with:
   # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c425e76621f7..f2a45e88afd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3039,6 +3039,7 @@ with pkgs;
   inherit (callPackages ../servers/nextcloud { })
     nextcloud31
     nextcloud32
+    nextcloud33
     ;
 
   nextcloud31Packages = callPackage ../servers/nextcloud/packages { ncVersion = "31"; };
