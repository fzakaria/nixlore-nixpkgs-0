From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rosec-bitwarden-sm: install the wasm provider and its policy sidecar
Date: Sun, 22 Nov 2026 09:09:01 +0000
Message-ID: <591653.patch.4db5da367a64@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/4db5da367a6469bcdcd49face7e41a31a6dd1a8d
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 pkgs/by-name/ro/rosec-bitwarden-sm/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
index 8872015019e9..9c6252716428 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
@@ -14,11 +14,24 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   cargoHash = "sha256-2I43Xf8TH1EL6hp/OgMljJwozac+dRMpeY4jCOyC2Wg=";
 
+  installPhase = ''
+    runHook preInstall
+    wasm=$(find target -type f \( -name rosec_bitwarden_sm.wasm -o -name librosec_bitwarden_sm.wasm \) -print -quit)
+    test -n "$wasm"
+    install -Dm644 "$wasm" "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}"
+    install -Dm644 rosec_bitwarden_sm.wasm.policy.toml \
+      "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}.policy.toml"
+    runHook postInstall
+  '';
+
+  passthru = {
+    rosecWasmFile = "rosec_bitwarden_sm.wasm";
+    updateScript = nix-update-script { };
+  };
+
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
 
-  passthru.updateScript = nix-update-script { };
-
   __structuredAttrs = true;
 
   meta = {
