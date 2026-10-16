From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmaster: only update to stable GitHub releases
Date: Fri, 16 Oct 2026 09:10:00 +0000
Message-ID: <574771.patch.ba7ce8665d38@nixpkgs.nixlore.dev>
In-Reply-To: <574771@nixpkgs.nixlore.dev>
References: <574771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574771/commits/ba7ce8665d384afe09cc6a7bacfb77fcbf53b88e
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream creates tags without a release (v2.2.2, v2.2.4) and re-points
the tags of staging pre-releases after publishing them (v2.2.3, v2.2.5).

nix-update's default releases.atom feed lists bare tags and has no
pre-release flag, so the update script picked up the unreleased v2.2.4
and would propose the v2.2.5 staging pre-release next.
--use-github-releases queries the releases API instead, which skips
both bare tags and pre-releases.
---
 pkgs/by-name/po/portmaster/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 7510f3b12fe6..4814ffe38071 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -270,8 +270,11 @@ buildGoModule (finalAttrs: {
 
     tests = { inherit (nixosTests) portmaster; };
 
+    # Upstream tags unreleased builds and re-tags staging pre-releases, so only
+    # follow releases marked stable on GitHub (moved tags break pinned hashes).
     updateScript = nix-update-script {
       extraArgs = [
+        "--use-github-releases"
         "--subpackage"
         "portmasterUI"
         "--subpackage"
