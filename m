From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pelican-panel: fix update script to work with r-ryantm
Date: Mon, 07 Dec 2026 10:43:15 +0000
Message-ID: <598704.patch.95bd5120c29b@nixpkgs.nixlore.dev>
In-Reply-To: <598704@nixpkgs.nixlore.dev>
References: <598704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598704/commits/95bd5120c29b863eed562804913aeb0cae749213
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-panel/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index 057655b13289..e23c43a97815 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -40,15 +40,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       pname
       src
       version
+      vendorHash
       ;
     strictDeps = true;
-    vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
   };
 
+  vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
+
   # Disable plugin page until support is added in NixOS module
   patches = lib.optional (!enablePlugins) ./disable-plugin-page.patch;
 
-  offlineCache = fetchYarnDeps {
+  yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-SJInvbGjDg3Ook8HDTBoiJqfRN1rN2pi9YBSGgDfv58=";
   };
