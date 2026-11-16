From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] makeFontsCache: enable strictDeps, enable structuredAttrs
Date: Mon, 16 Nov 2026 13:18:18 +0000
Message-ID: <589008.patch.75b9ae602de2@nixpkgs.nixlore.dev>
In-Reply-To: <589008@nixpkgs.nixlore.dev>
References: <589008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589008/commits/75b9ae602de29b87264b92f04fe25f45df1d53a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/make-fonts-cache.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 9351a5179226..59d3418cbe83 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -24,6 +24,8 @@ runCommand "fc-cache"
   {
     preferLocalBuild = true;
     allowSubstitutes = false;
+    strictDeps = true;
+    __structuredAttrs = true;
   }
   ''
     export FONTCONFIG_FILE=$(pwd)/fonts.conf
