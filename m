From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/45] canon-capt: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:43 +0000
Message-ID: <492165.patch.71f1a1053e72@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/71f1a1053e724486d07fcb4b8290f058dd237898
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canon-capt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canon-capt/package.nix b/pkgs/by-name/ca/canon-capt/package.nix
index 389e7c898eda..52219a33e7f8 100644
--- a/pkgs/by-name/ca/canon-capt/package.nix
+++ b/pkgs/by-name/ca/canon-capt/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   # Fix for 'ppdc: Unable to find include file "<font.defs>"', which blocks '*.ppd' generation.
   # Issue occurs in hermetic sandbox; this workaround is the current solution.
   # Source: https://github.com/NixOS/nixpkgs/blob/9997402000a82eda4327fde36291234118c7515e/pkgs/misc/drivers/hplip/default.nix#L160
-  CUPS_DATADIR = "${cups}/share/cups";
+  env.CUPS_DATADIR = "${cups}/share/cups";
 
   configurePhase = ''
     runHook preConfigure
