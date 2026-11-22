From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rosec-gnome-keyring: install the wasm provider and its policy sidecar
Date: Sun, 22 Nov 2026 09:09:02 +0000
Message-ID: <591653.patch.d6dad61b450b@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/d6dad61b450b71bf28116ed0f0f59017a83ffbc4
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 pkgs/by-name/ro/rosec-gnome-keyring/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
index aa83cdfb7059..96fa03ea44b3 100644
--- a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
+++ b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
@@ -14,11 +14,24 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   cargoHash = "sha256-puK69pWm+fCPjDgYJJKM/TDBC9/J9R1LGFxyUFYFLwg=";
 
+  installPhase = ''
+    runHook preInstall
+    wasm=$(find target -type f \( -name rosec_gnome_keyring.wasm -o -name librosec_gnome_keyring.wasm \) -print -quit)
+    test -n "$wasm"
+    install -Dm644 "$wasm" "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}"
+    install -Dm644 rosec_gnome_keyring.wasm.policy.toml \
+      "$out/lib/rosec/providers/${finalAttrs.passthru.rosecWasmFile}.policy.toml"
+    runHook postInstall
+  '';
+
+  passthru = {
+    rosecWasmFile = "rosec_gnome_keyring.wasm";
+    updateScript = nix-update-script { };
+  };
+
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
 
-  passthru.updateScript = nix-update-script { };
-
   __structuredAttrs = true;
 
   meta = {
