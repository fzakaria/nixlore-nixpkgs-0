From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] repro-env: correctly depend on podman
Date: Mon, 27 Apr 2026 23:23:06 +0000
Message-ID: <514247.patch.4f267d76aa0b@nixpkgs.nixlore.dev>
In-Reply-To: <514247@nixpkgs.nixlore.dev>
References: <514247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514247/commits/4f267d76aa0bd7301f659d5919757b05c7dc2284
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repro-env/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/repro-env/package.nix b/pkgs/by-name/re/repro-env/package.nix
index 6e8a5d32b32a..5a683cb83c40 100644
--- a/pkgs/by-name/re/repro-env/package.nix
+++ b/pkgs/by-name/re/repro-env/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  podman,
   versionCheckHook,
 }:
 
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  env.REPRO_ENV_PODMAN_BINARY = lib.getExe' podman "podman";
+
   meta = {
     changelog = "https://github.com/kpcyrd/repro-env/releases/tag/v${finalAttrs.version}";
     description = "Dependency lockfiles for reproducible build environments";
