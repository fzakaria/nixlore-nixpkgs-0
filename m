From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fetchPnpmDeps: require new fetcherVersion for new pnpm versions
Date: Sat, 03 Oct 2026 21:21:43 +0000
Message-ID: <569968.patch.91cb03d713aa@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968/commits/91cb03d713aa2f3b05c20026789efd17b751b6cd
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pnpm 12 releases have increasingly become hard to maintain, we
introduce a new fetcher version to force everyone to regenerate their
hashes. This sucks but is the only way out.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index f46bbd9ea919..139a977c3a38 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -20,6 +20,7 @@ let
     3 # Build a reproducible tarball. See https://github.com/NixOS/nixpkgs/pull/469950
     4 # Dump SQLite database to an SQL file. See https://github.com/NixOS/nixpkgs/pull/522703
     5 # Keep virtual store materializations out of the archived store. See https://github.com/NixOS/nixpkgs/pull/565315
+    6 # No changes to fetcher, allows newer pnpm 12 versions to work
   ];
 in
 {
@@ -70,6 +71,10 @@ in
       !(fetcherVersion == 3 && lib.versionAtLeast pnpm.version "11.0.0")
       || throw "fetchPnpmDeps `fetcherVersion = 3` is no longer supported for `pnpm_11` or newer. Please upgrade to the latest, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
 
+    assert
+      (lib.versionAtLeast pnpm.version "12.10.0" -> fetcherVersion >= 6)
+      || throw "fetchPnpmDeps `fetcherVersion = ${toString fetcherVersion}` is not supported for pnpm ${pnpm.version}. Please upgrade to the latest, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
+
     stdenvNoCC.mkDerivation (
       finalAttrs:
       (
