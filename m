From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 2.4.1 -> 2.5.2
Date: Thu, 29 Jan 2026 21:28:20 +0000
Message-ID: <485142.patch.e33521f3fce2@nixpkgs.nixlore.dev>
In-Reply-To: <485142@nixpkgs.nixlore.dev>
References: <485142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485142/commits/e33521f3fce20c03a63b6672bdd7dc63b8fb9e70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/releases/tag/v2.5.0
https://github.com/immich-app/immich/releases/tag/v2.5.2

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit e447f6c2393f2bb0ea1cccb0499b0132ea46caa2)
---
 pkgs/by-name/im/immich-cli/package.nix |  3 +--
 pkgs/by-name/im/immich/package.nix     | 12 ++++++------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index 1203a1630f24..1d9837eb8845 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -10,8 +10,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "immich-cli";
-  version = "2.2.105";
-  inherit (immich) src pnpmDeps;
+  inherit (immich) version src pnpmDeps;
 
   postPatch = ''
     local -r cli_version="$(jq -r .version cli/package.json)"
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index b55fa6fdb5ed..4862f3a9f4c5 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -115,27 +115,27 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "2.4.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AOtKRK2vRQKoQAzU4P3h4tQebpWPF3zIWLcToKaU0Lc=";
+    hash = "sha256-e3gU2pSnbYQQU3SxGaJs8dwfTMpeGTz7dcFCmc7Pi/o=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 2;
-    hash = "sha256-1UhyEHSGNWSNvzDJUSojIoIJA/Gz8KMAGMsL2XZfS5s=";
+    fetcherVersion = 3;
+    hash = "sha256-+2rm184Hb+S75VyDn3FU36M/3SH2hUDYbKotIGopmvU=";
   };
 
   postPatch = ''
     # pg_dumpall fails without database root access
     # see https://github.com/immich-app/immich/issues/13971
-    substituteInPlace server/src/services/backup.service.ts \
-      --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/pg_dumpall`' '`pg_dump`'
+    substituteInPlace server/src/utils/database-backups.ts \
+      --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/''${bin}`' '`''${bin}`'
   '';
 
   nativeBuildInputs = [
