From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/51] git-review: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:35 +0000
Message-ID: <488870.patch.7878056615d1@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/7878056615d1572c8624a4c07a0a625bc13cd75a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-review/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-review/package.nix b/pkgs/by-name/gi/git-review/package.nix
index baadc1a1e563..4e4ec082770c 100644
--- a/pkgs/by-name/gi/git-review/package.nix
+++ b/pkgs/by-name/gi/git-review/package.nix
@@ -12,7 +12,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # Manually set version because pbr wants to get it from the git
   # upstream repository (and we are installing from tarball instead)
-  PBR_VERSION = finalAttrs.version;
+  env.PBR_VERSION = finalAttrs.version;
 
   # fetchFromGitea fails trying to download archive file
   src = fetchgit {
