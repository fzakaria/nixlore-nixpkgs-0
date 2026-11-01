From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: remove unused checkTargets
Date: Sun, 01 Nov 2026 14:00:30 +0000
Message-ID: <581770.patch.cf1394183a03@nixpkgs.nixlore.dev>
In-Reply-To: <581770@nixpkgs.nixlore.dev>
References: <581770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581770/commits/cf1394183a03408f831e2e3cc1b966f5d6d98484
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only checkTarget (singular) is used automatically.

Cf. the build log: `make check` is run, not `make installcheck`.

Using `checkTarget = "installcheck";` breaks the build.
---
 pkgs/by-name/fi/findent/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index c083788b4535..7dc2681b5845 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  checkTargets = [ "installcheck" ];
-
   meta = {
     description = "Fortran source code formatter";
     homepage = "https://sourceforge.net/projects/findent/";
