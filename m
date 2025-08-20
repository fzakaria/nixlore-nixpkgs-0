From: =?utf-8?q?Marcel_M=C3=BCller?= <neikos@neikos.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmtools: Add Debian 13 "Trixie" (amd64 and i386)
Date: Wed, 20 Aug 2025 07:52:13 +0000
Message-ID: <435200.patch.971d45d94a80@nixpkgs.nixlore.dev>
In-Reply-To: <435200@nixpkgs.nixlore.dev>
References: <435200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435200/commits/971d45d94a80b36c5ef8a8d9d60130a779ce4f32
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcel Müller <neikos@neikos.email>
---
 pkgs/build-support/vm/default.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index ec63d4335d24..55647b404ea8 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1093,6 +1093,28 @@ rec {
       urlPrefix = "https://snapshot.debian.org/archive/debian/20231124T031419Z";
       packages = commonDebianPackages;
     };
+
+    debian13i386 = {
+      name = "debian-13.0-trixie-i386";
+      fullName = "Debian 13.0 Trixie (i386)";
+      packagesList = fetchurl {
+        url = "https://snapshot.debian.org/archive/debian/20250819T202603Z/dists/trixie/main/binary-i386/Packages.xz";
+        hash = "sha256-fXjhaG1Y+kn6iMEtqVZLwYN7lZ0cEQKVfMS3hSHJipY=";
+      };
+      urlPrefix = "https://snapshot.debian.org/archive/debian/20250819T202603Z";
+      packages = commonDebianPackages;
+    };
+
+    debian13x86_64 = {
+      name = "debian-13.0-trixie-amd64";
+      fullName = "Debian 13.0 Trixie (amd64)";
+      packagesList = fetchurl {
+        url = "https://snapshot.debian.org/archive/debian/20250819T202603Z/dists/trixie/main/binary-amd64/Packages.xz";
+        hash = "sha256-15cDoCcTv3m5fiZqP1hqWWnSG1BVUZSrm5YszTSKQs4=";
+      };
+      urlPrefix = "https://snapshot.debian.org/archive/debian/20250819T202603Z";
+      packages = commonDebianPackages;
+    };
   };
 
   # Common packages for Fedora images.
