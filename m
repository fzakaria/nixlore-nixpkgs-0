From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: use `mesonCheckPhase` for `installCheckPhase`
Date: Fri, 03 Jul 2026 23:34:12 +0000
Message-ID: <538275.patch.22b5de3bae52@nixpkgs.nixlore.dev>
In-Reply-To: <538275@nixpkgs.nixlore.dev>
References: <538275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538275/commits/22b5de3bae52972d456a71fd5a10b0094ad34604
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets us `--print-errorlogs` and `--timeout-multiplier=0` for free.

Port of upstream [0] and [1].

[0]: https://git.lix.systems/lix-project/lix/commit/e6da29ad6b6d15b67fdd6f862f2a939a4542ee7b
[1]: https://git.lix.systems/lix-project/lix/commit/52872026fb77054c51a9b79c6ae93a17ecec8d89

Co-authored-by: Emily <hello@emily.moe>
---
 pkgs/tools/package-management/lix/common-lix.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 924780ba78b5..0247befc396c 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -463,8 +463,13 @@ stdenv.mkDerivation (finalAttrs: {
 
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
