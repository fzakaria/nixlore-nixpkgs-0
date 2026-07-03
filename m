From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-unwrapped: drop legacy aliases
Date: Fri, 03 Jul 2026 02:48:12 +0000
Message-ID: <538012.patch.14a664ac5c6e@nixpkgs.nixlore.dev>
In-Reply-To: <538012@nixpkgs.nixlore.dev>
References: <538012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538012/commits/14a664ac5c6e9894b4a4cd25c98a1be1dc3e292f
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these were added during the by-name migration 58c1eb6eae88.

users on master have had 6 months to act; users of the nixos-26.05
branch get the entire release cycle to act (don't backport).
---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 85293e0b650d..4333d1ce35f5 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -304,10 +304,6 @@ stdenv.mkDerivation (finalAttrs: {
       vapoursynth
       ;
 
-    # Should be removed in the future. These can't be added to `pkgs/top-level/aliases.nix`.
-    scripts = throw "'mpv-unwrapped.scripts' has been removed. Please use 'mpvScripts' instead."; # Added 2025-12-29
-    wrapper = throw "'mpv-unwrapped.wrapper' has been removed. Please use 'mpv.override' instead."; # Added 2025-12-29
-
     tests = {
       inherit (nixosTests) mpv;
 
