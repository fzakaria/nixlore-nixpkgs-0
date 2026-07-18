From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: fix cross compilation
Date: Sat, 18 Jul 2026 21:18:03 +0000
Message-ID: <543322.patch.d542ef406161@nixpkgs.nixlore.dev>
In-Reply-To: <543322@nixpkgs.nixlore.dev>
References: <543322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543322/commits/d542ef406161bcc79b9a4bc2c38ecc496c8958d4
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.delta`

the pattern to use an emulator when generating shell completions is
well-established, see e.g. pkgs/by-name/st/starship/package.nix.
it evaluates to a lightweight `exec "$@"` when emulation isn't required.
---
 pkgs/by-name/de/delta/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 3506927618c3..181fed03a40c 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   rustPlatform,
+  buildPackages,
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
@@ -42,12 +43,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
-  postInstall = ''
-    installShellCompletion --cmd delta \
-      --bash <($out/bin/delta --generate-completion bash) \
-      --fish <($out/bin/delta --generate-completion fish) \
-      --zsh <($out/bin/delta --generate-completion zsh)
-  '';
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd delta \
+        --bash <(${emulator} $out/bin/delta --generate-completion bash) \
+        --fish <(${emulator} $out/bin/delta --generate-completion fish) \
+        --zsh <(${emulator} $out/bin/delta --generate-completion zsh)
+    ''
+  );
 
   # test_env_parsing_with_pager_set_to_bat sets environment variables,
   # which can be flaky with multiple threads:
