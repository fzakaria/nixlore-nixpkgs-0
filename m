From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] git-latexdiff: use --replace-fail in substitution
Date: Thu, 20 Nov 2025 06:44:26 +0000
Message-ID: <463389.patch.480985dd9ac4@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/480985dd9ac448adcd688c52c6e01cd3b3aac9d8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-latexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index f03dc904315b..a092f005edf9 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace git-latexdiff \
-      --replace "@GIT_LATEXDIFF_VERSION@" "v${finalAttrs.version}"
+      --replace-fail "@GIT_LATEXDIFF_VERSION@" "v${finalAttrs.version}"
     patchShebangs git-latexdiff
   '';
 
