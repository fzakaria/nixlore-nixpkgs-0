From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.11] misskey: apply patch for CVE-2025-66402
Date: Thu, 15 Jan 2026 08:08:43 +0000
Message-ID: <480284.patch.fdf3e714c43c@nixpkgs.nixlore.dev>
In-Reply-To: <480284@nixpkgs.nixlore.dev>
References: <480284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480284/commits/fdf3e714c43cce8c348e4d84a12fc39f04f5f95f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patches misskey for CVE-2025-66402.

The change is only targeting nixos-25.11 because misskey has been bumped
to a newer version in unstable that's no longer vulnerable to this, but
which could also be too breaking to backport.

See the discussion in #477674
---
 pkgs/by-name/mi/misskey/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index c6a90bde5c48..648514a1422e 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  fetchpatch,
   gitUpdater,
   nodejs,
   pnpm_9,
@@ -30,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./pnpm-lock.yaml.patch
+    (fetchpatch {
+      name = "CVE-2025-66402.patch";
+      url = "https://github.com/misskey-dev/misskey/commit/dc77d59f8712d3fe0b73cd4af2035133839cd57b.patch";
+      hash = "sha256-2hRXW2tzPi/3KUw27TRaBTmLKCDJqG26uN9lVrtg4To=";
+    })
   ];
 
   nativeBuildInputs = [
