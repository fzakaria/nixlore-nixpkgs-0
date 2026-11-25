From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261119 -> 11.0-20261124
Date: Wed, 25 Nov 2026 18:44:49 +0000
Message-ID: <593222.patch.532e03a5576c@nixpkgs.nixlore.dev>
In-Reply-To: <593222@nixpkgs.nixlore.dev>
References: <593222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593222/commits/532e03a5576c469d9ac5aaeb23fee6199a59b776
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index bcb472ce52b2..bf6c12935d60 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261119";
+  version = "11.0-20261124";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-S2TQATsTMY9W5/Gmhgr9SAPTXrtOHmDpnf/ZpNSW/4I=";
+        hash = "sha256-N/FA5fy0Bpt+DYpcUzK2hYK7FlyrbDqxEtWuFqOJMM4=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
@@ -24,7 +24,7 @@ mkProtonBinDerivation (finalAttrs: {
 
   passthru.updateScript = proton-bin-update-script {
     latestVersionCommand = ''
-      curl -fsSL "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
+      curl -fsSL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
         | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
     '';
   };
