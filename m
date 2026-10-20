From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cataclysm-dda: fix build with GCC 16
Date: Tue, 20 Oct 2026 20:44:37 +0000
Message-ID: <576540.patch.3279d5b4bee6@nixpkgs.nixlore.dev>
In-Reply-To: <576540@nixpkgs.nixlore.dev>
References: <576540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576540/commits/3279d5b4bee64bbeff3503169c0630f130000906
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16's new -Wsfinae-incomplete fires on forward-declared types used in
SFINAE traits (e.g. std::reference_wrapper<vehicle>), and upstream's
-Werror turns it into a build failure. Demote it to a warning like
upstream does since https://github.com/CleverRaven/Cataclysm-DDA/pull/86841,
which is not in any 0.I release and doesn't apply cleanly as a patch.

Fixes both cataclysm-dda and cataclysm-dda-git.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/games/cataclysm-dda/common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index df6a40b8afc0..f22c3645f7af 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -44,7 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'data/font/' 'font/'
   '';
 
-  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-Wno-missing-noreturn";
+  env.NIX_CFLAGS_COMPILE = toString (
+    optionals stdenv.hostPlatform.isDarwin [ "-Wno-missing-noreturn" ]
+    # GCC 16's -Wsfinae-incomplete fires on forward-declared types used in SFINAE traits;
+    # upstream demotes it to a warning in https://github.com/CleverRaven/Cataclysm-DDA/pull/86841
+    ++ optionals stdenv.cc.isGNU [ "-Wno-error=sfinae-incomplete" ]
+  );
 
   makeFlags = [
     "PREFIX=$(out)"
