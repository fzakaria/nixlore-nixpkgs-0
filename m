From: "Anna Oake" <anna@oa.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satdump: fix build with gcc15
Date: Fri, 02 Jan 2026 13:33:45 +0000
Message-ID: <476236.patch.42cbed8e5234@nixpkgs.nixlore.dev>
In-Reply-To: <476236@nixpkgs.nixlore.dev>
References: <476236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476236/commits/42cbed8e5234287c4453945c4409f15a265c368e
X-GitHub-Login: anna-oake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satdump/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
index 4ca5fb9d77da..dade08c808b2 100644
--- a/pkgs/by-name/sa/satdump/package.nix
+++ b/pkgs/by-name/sa/satdump/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   cmake,
   pkg-config,
@@ -52,6 +53,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+Sne+NMwnIAs3ff64fBHAIE4/iDExIC64sXtO0LJwI0=";
   };
 
+  patches = [
+    # fixes build with GCC 15 until newer satdump release is available
+    (fetchpatch {
+      url = "https://github.com/SatDump/SatDump/commit/2b0a874f38d9310e3e4cbc56cfcc69cb0a59e035.patch";
+      name = "fix-build-with-gcc15.patch";
+      hash = "sha256-RYNLax/VA7cT7wP88hG5cb2BDkEMMZu2v2CKo/hqwCE=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src-core/CMakeLists.txt \
       --replace-fail '$'{CMAKE_INSTALL_PREFIX}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR}
