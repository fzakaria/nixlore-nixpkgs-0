From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-x: 2026.10.01 -> 2026.12.01
Date: Wed, 02 Dec 2026 19:09:42 +0000
Message-ID: <596767.patch.cfd5203882aa@nixpkgs.nixlore.dev>
In-Reply-To: <596767@nixpkgs.nixlore.dev>
References: <596767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596767/commits/cfd5203882aa0864b685c71ef54102ab7829d485
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch passthru.updateScript from ignoredVersions to allowedVersions so suffixed tags such as -osfree and -ai are excluded.
---
 pkgs/by-name/do/dosbox-x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
index 0d9917f95e6a..d0cf0b8801da 100644
--- a/pkgs/by-name/do/dosbox-x/package.nix
+++ b/pkgs/by-name/do/dosbox-x/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosbox-x";
-  version = "2026.10.01";
+  version = "2026.12.01";
 
   src = fetchFromGitHub {
     owner = "joncampbell123";
     repo = "dosbox-x";
     rev = "dosbox-x-v${finalAttrs.version}";
-    hash = "sha256-HgR6AAhyX++LSDfT5y6Nl/574PFJwLHDTxPDmgBrckU=";
+    hash = "sha256-xM1jCIevYOnl/rjlYjvy/8bsiZtUkKCE27Z01wGpsaQ=";
   };
 
   # sips is unavailable in sandbox, replacing with imagemagick breaks build due to wrong Foundation propagation(?) so don't generate resolution variants
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     updateScript = gitUpdater {
       rev-prefix = "dosbox-x-v";
-      ignoredVersions = "-osfree$";
+      allowedVersions = "^[0-9]{4}\\.[0-9]{2}\\.[0-9]{2}$";
     };
   };
 
