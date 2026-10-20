From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: use only the system CA store
Date: Tue, 20 Oct 2026 22:56:38 +0000
Message-ID: <576587.patch.911b5dad062b@nixpkgs.nixlore.dev>
In-Reply-To: <576587@nixpkgs.nixlore.dev>
References: <576587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576587/commits/911b5dad062b0f96916317134d7e9ffe5aee6a71
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set UV_SYSTEM_CERTS=1 by default with a wrapper. uv then trusts the
platform store (SSL_CERT_FILE, SSL_CERT_DIR or /etc/ssl/certs) through
rustls-platform-verifier. It does not use the Mozilla roots that
webpki-root-certs compiles into the binary. A cacert update now also
updates the trust of uv. uvx runs the wrapped uv, so it gets the same
setting. Users can still set UV_SYSTEM_CERTS=0 or use --no-system-certs.

Part of #576544.

Assisted-by: Claude Code (claude-opus-5)
Not-cherry-picked-because: updating minor versions which has already advanced to the next major on unstable
---
 pkgs/by-name/uv/uv/package.nix | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index d4a12395995d..03352fa61bc2 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -9,6 +9,7 @@
 
   # nativeBuildInputs
   installShellFiles,
+  makeBinaryWrapper,
 
   buildPackages,
   versionCheckHook,
@@ -34,7 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   cargoBuildFlags = [
     "--package"
@@ -44,17 +48,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests require python3
   doCheck = false;
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-    let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    in
-    ''
-      installShellCompletion --cmd uv \
-        --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
-        --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
-        --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
-    ''
-  );
+  postInstall =
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+      let
+        emulator = stdenv.hostPlatform.emulator buildPackages;
+      in
+      ''
+        installShellCompletion --cmd uv \
+          --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
+          --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
+          --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
+      ''
+    )
+    # uvx runs the uv next to it, so the wrapper also covers uvx.
+    + ''
+      wrapProgram $out/bin/uv --set-default UV_SYSTEM_CERTS 1
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
