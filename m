From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offlineimap: 8.0.1 -> 8.0.2
Date: Mon, 13 Apr 2026 02:39:01 +0000
Message-ID: <509441.patch.ea5c05375587@nixpkgs.nixlore.dev>
In-Reply-To: <509441@nixpkgs.nixlore.dev>
References: <509441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509441/commits/ea5c053755877f385a00b6b3071da92a24beb202
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offlineimap/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/of/offlineimap/package.nix b/pkgs/by-name/of/offlineimap/package.nix
index be6a3f4b5b66..313391fd1a14 100644
--- a/pkgs/by-name/of/offlineimap/package.nix
+++ b/pkgs/by-name/of/offlineimap/package.nix
@@ -10,30 +10,20 @@
   libxslt,
   testers,
   offlineimap,
-  fetchpatch,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "offlineimap";
-  version = "8.0.1";
+  version = "8.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OfflineIMAP";
     repo = "offlineimap3";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Aigh2B4MTAOeUprtcK9kOx+aG4yCmGZoWTLmYYhrfXA=";
+    hash = "sha256-mysvqltO4x2dD8V+FAGOnDw5lQ8bgDwXFK9n15fbUdI=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/OfflineIMAP/offlineimap3/pull/225
-      name = "duplicate-bin.patch";
-      url = "https://github.com/OfflineIMAP/offlineimap3/commit/64557d2251f0d911c215eb743f6bfe8de8dfc042.patch";
-      hash = "sha256-Agy38fLt2k9AwPmGBoQxUD7+FD3qJzj89A13SQr0/nU=";
-    })
-  ];
-
   postPatch = ''
     # Skip xmllint to stop failures due to no network access
     sed -i docs/Makefile -e "s|a2x -v -d |a2x -L -v -d |"
@@ -64,11 +54,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     urllib3
   ];
 
-  # https://github.com/OfflineIMAP/offlineimap3/pull/232
-  pythonRelaxDeps = [
-    "urllib3"
-  ];
-
   postInstall = ''
     make -C docs man
     installManPage docs/offlineimap.1
