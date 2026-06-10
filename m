From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] maintainers/scripts/coverage.nix: set gittag
Date: Wed, 10 Jun 2026 00:56:16 +0000
Message-ID: <530162.patch.59c445306bc8@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/59c445306bc80a69c2f6082b0d83815eca8dd643
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index a5d00d036e5c..7983dd6c7a3a 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -226,17 +226,20 @@ let
       __structuredAttrs = package.__structuredAttrs;
       # https://github.com/NixOS/nixpkgs/issues/325892
       srihash = !(lib.hasInfix ":" package.src.hash);
+      ${if package.src ? gitRepoUrl then "gittag" else null} = package.src.tag != null;
+
       # ${ if ? then } syntax over // optionalAttrs for perf benefits
       # see https://github.com/NixOS/nixpkgs/pull/506793
       # premature optimization can be fun :)
       languageAttrs = {
-        # python
+        ## python
         ${if package ? pyproject then "pyproject" else null} =
           package.pyproject != null && package.pyproject != false;
+
         # checks pyproject because its in all python builders
         ${if package ? pyproject then "pythonImportsCheck" else null} = package ? pythonImportsCheck;
 
-        # node/npm
+        ## node/npm
         # https://github.com/NixOS/nixpkgs/issues/529285
         ${if package ? pnpmDeps then "pnpm" else null} =
           package.pnpmDeps.pnpm.version or (lib.getVersion package.pnpmDeps.pnpm);
@@ -249,7 +252,7 @@ let
         } =
           true;
 
-        # rust
+        ## rust
         # https://github.com/NixOS/nixpkgs/issues/327064
         ${if package ? cargoDeps && package.cargoDeps ? lockFile then "lockFile" else null} = true; # want to get rid of these
 
