From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libapparmor: fix build against swig 4.5
Date: Wed, 19 Aug 2026 18:47:39 +0000
Message-ID: <554403.patch.3aa7faa8c1f1@nixpkgs.nixlore.dev>
In-Reply-To: <554403@nixpkgs.nixlore.dev>
References: <554403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554403/commits/3aa7faa8c1f1b12179e232ecb09131b92b9d3fc2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libapparmor/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index 6b51edcba633..78104dfcd41e 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   autoreconfHook,
   autoconf-archive,
   pkg-config,
@@ -42,6 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/libraries/libapparmor";
 
+  patches = [
+    # Fix build against SWIG >= 4.5
+    # https://gitlab.com/apparmor/apparmor/-/merge_requests/2191
+    (fetchpatch {
+      name = "swig-4.5-compat";
+      url = "https://gitlab.com/apparmor/apparmor/-/commit/6b80489953728aab8aeb4f9075283feb26e2e262.patch";
+      relative = "libraries/libapparmor";
+      hash = "sha256-n28S10obmXmp5X1+mLyY2Pfr/nQ4VtnkPxdCmvLMaaw=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace swig/perl/Makefile.am \
       --replace-fail install_vendor install_site
