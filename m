From: "James Eapen" <james.eapen@vai.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htslib: add libdeflate as a build dependency
Date: Fri, 20 Feb 2026 18:02:10 +0000
Message-ID: <492537.patch.75642724eff7@nixpkgs.nixlore.dev>
In-Reply-To: <492537@nixpkgs.nixlore.dev>
References: <492537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492537/commits/75642724eff74b689fed49fcc4143ba9568eed3a
X-GitHub-Login: jamespeapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the htslib INSTALL page:
'libdeflate (optional, but strongly recommended for faster gzip)'
(https://github.com/samtools/htslib/blob/acc28ac1e52efcdd9a06706aaf0021e1082ef1ba/INSTALL#L41C1-L41C68)

Using libdeflate significantly speeds up tabix query operations.
---
 pkgs/by-name/ht/htslib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index c65baa3ff342..fdb42b4f3c14 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -7,6 +7,7 @@
   bzip2,
   xz,
   curl,
+  libdeflate,
   perl,
 }:
 
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     xz
     curl
+    libdeflate
   ];
 
   configureFlags =
