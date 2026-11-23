From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] fairywren: enable structuredAttrs, strictDeps, and restrict to Linux
Date: Mon, 23 Nov 2026 21:25:10 +0000
Message-ID: <592270.patch.38100af43664@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/38100af43664c71a15782af6ffabfd940ec94902
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/fa/fairywren/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 84e033aed791..56ce6ada2a4b 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -21,6 +21,9 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
 
   stdenvNoCC.mkDerivation
   {
+    __structuredAttrs = true;
+    strictDeps = true;
+
     inherit pname;
     version = "0-unstable-2026-11-01";
 
@@ -59,7 +62,7 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
       description = "FairyWren Icon Set";
       homepage = "https://gitlab.com/FreshDoctor/FairyWren-Icons";
       maintainers = with lib.maintainers; [ iamanaws ];
-      platforms = lib.platforms.all;
+      platforms = lib.platforms.linux;
       license = lib.licenses.gpl3Plus;
     };
   }
