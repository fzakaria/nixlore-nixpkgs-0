From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "firefoxpwa: fix build failure with wrapper"
Date: Fri, 05 Jun 2026 14:45:58 +0000
Message-ID: <528452.patch.5f94c4782258@nixpkgs.nixlore.dev>
In-Reply-To: <528452@nixpkgs.nixlore.dev>
References: <528452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528452/commits/5f94c4782258d84ed37ca141f86ee12319cdf95d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index a49f5b73a0da..522bbde6d57e 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -83,11 +83,6 @@ rustPlatform.buildRustPackage rec {
 
     wrapProgram $out/bin/firefoxpwa-connector \
       --prefix FFPWA_SYSDATA : "$out/share/firefoxpwa"
-
-    # Create empty `lib/firefoxpwa` directory so the Firefox wrapper won't fail
-    # trying to disable the update checks. It will try to write to
-    # `$out/lib/firefoxpwa/is-packaged-app`, which doesn't exist by default.
-    # mkdir $out/lib/firefoxpwa
   '';
 
   passthru = {
