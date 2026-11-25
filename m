From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261119 -> 11.0-20261124
Date: Wed, 25 Nov 2026 18:44:50 +0000
Message-ID: <593222.patch.4f6193ce568f@nixpkgs.nixlore.dev>
In-Reply-To: <593222@nixpkgs.nixlore.dev>
References: <593222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593222/commits/4f6193ce568f79593ddbf2720b6c2b65a4c410b7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 2d7c3b83f6e3..d7cc0a7822d6 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261119";
+  version = "11.0-20261124";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-K+cbj/GScTE49PIiI2RpWyUVv4Mk43ZM8nHRiSKB4/w=";
+        hash = "sha256-wVHuWGwwpbSIyKxKuZj2CrRwAdJsIMHymPQEYWh7aTs=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
@@ -24,7 +24,7 @@ mkProtonBinDerivation (finalAttrs: {
 
   passthru.updateScript = proton-bin-update-script {
     latestVersionCommand = ''
-      curl -fsSL "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
+      curl -fsSL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
         | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
     '';
   };
