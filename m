From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] rosec-bitwarden-pm: install the wasm provider and its policy sidecar
Date: Sun, 22 Nov 2026 09:09:00 +0000
Message-ID: <591653.patch.a5bda1fd1dac@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/a5bda1fd1dac6cecf3345b52c86994f31e2a9fe3
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 pkgs/by-name/ro/rosec-bitwarden-pm/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
index 8d527b904581..76b09b0ea3e4 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
@@ -14,11 +14,25 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   cargoHash = "sha256-8UdlzBe+igpM8OwtYCJDkm5NqEA01iGDrQVwaOQWJ+M=";
 
+  # cargo's default install hook does not copy cdylib .wasm outputs.
+  installPhase = ''
+    runHook preInstall
+    wasm=$(find target -type f \( -name rosec_bitwarden_pm.wasm -o -name librosec_bitwarden_pm.wasm \) -print -quit)
+    test -n "$wasm"
+    install -Dm644 "$wasm" "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}"
+    install -Dm644 rosec_bitwarden_pm.wasm.policy.toml \
+      "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}.policy.toml"
+    runHook postInstall
+  '';
+
+  passthru = {
+    rosecWasmFile = "rosec_bitwarden_pm.wasm";
+    updateScript = nix-update-script { };
+  };
+
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
 
-  passthru.updateScript = nix-update-script { };
-
   __structuredAttrs = true;
 
   meta = {
