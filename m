From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pelican-panel: fix update script to work with r-ryantm
Date: Mon, 07 Dec 2026 15:04:34 +0000
Message-ID: <598794.patch.9705fd5ef729@nixpkgs.nixlore.dev>
In-Reply-To: <598794@nixpkgs.nixlore.dev>
References: <598794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598794/commits/9705fd5ef7294ee2a1c658b55f53b3660913862b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95bd5120c29b863eed562804913aeb0cae749213)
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
