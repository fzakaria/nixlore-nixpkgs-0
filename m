From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipe-viewer: enable structured attrs
Date: Sun, 19 Jul 2026 17:07:47 +0000
Message-ID: <543552.patch.bbfaabbfc50e@nixpkgs.nixlore.dev>
In-Reply-To: <543552@nixpkgs.nixlore.dev>
References: <543552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543552/commits/bbfaabbfc50e4938a3627946299fe7103b31f4f6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add `strictDeps` for cleaner dependency separation
- Enable `__structuredAttrs` for by-name–compatible metadata
- No functional changes to build or runtime behavior
---
 pkgs/by-name/pi/pipe-viewer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pipe-viewer/package.nix b/pkgs/by-name/pi/pipe-viewer/package.nix
index 06390e235191..02e937b0173b 100644
--- a/pkgs/by-name/pi/pipe-viewer/package.nix
+++ b/pkgs/by-name/pi/pipe-viewer/package.nix
@@ -52,6 +52,9 @@ perlPackages.buildPerlModule rec {
     hash = "sha256-24y/4NfGAyGkn9kUnuEoibkzUPBkgabE/Jp7NUNIHco=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals withGtk3 [ wrapGAppsHook3 ];
 
   buildInputs = [
