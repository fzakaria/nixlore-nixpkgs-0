From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: use `mesonCheckPhase` for `installCheckPhase`
Date: Mon, 14 Sep 2026 01:27:47 +0000
Message-ID: <563056.patch.18754eab4d86@nixpkgs.nixlore.dev>
In-Reply-To: <563056@nixpkgs.nixlore.dev>
References: <563056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563056/commits/18754eab4d8634ef74f42ff458ce5b31260378ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets us `--print-errorlogs` and `--timeout-multiplier=0` for free.

Port of upstream [0] and [1].

[0]: https://git.lix.systems/lix-project/lix/commit/e6da29ad6b6d15b67fdd6f862f2a939a4542ee7b
[1]: https://git.lix.systems/lix-project/lix/commit/52872026fb77054c51a9b79c6ae93a17ecec8d89

Co-authored-by: Emily <hello@emily.moe>
(cherry picked from commit 22b5de3bae52972d456a71fd5a10b0094ad34604)
---
 pkgs/tools/package-management/lix/common-lix.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index fdd550e8c8d1..69df8f410298 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -482,8 +482,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   installCheckPhase = ''
     runHook preInstallCheck
-    flagsArray=($mesonInstallCheckFlags "''${mesonInstallCheckFlagsArray[@]}")
-    meson test --no-rebuild "''${flagsArray[@]}"
+
+    (
+      unset -v preCheck preCheckHooks postCheck postCheckHooks
+      mesonCheckFlags=("''${mesonInstallCheckFlags[@]}")
+      mesonCheckPhase
+    )
+
     runHook postInstallCheck
   '';
   hardeningDisable = [
