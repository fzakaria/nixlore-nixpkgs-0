From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] rosec-gnome-keyring-bin: init at 0.0.34
Date: Thu, 03 Sep 2026 10:55:03 +0000
Message-ID: <559492.patch.1dfe0964d106@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/1dfe0964d10668ec27482c51cd3c9bbf52cce12c
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a prebuilt variant of the GNOME keyring provider, fetching the signed
wasm bundle from the GitHub release. rosecd requires each provider to ship
a three-file bundle (.wasm + .wasm.policy.toml + .wasm.minisig) and
verifies the minisig against the keys embedded in the daemon, so a
package rebuilt from source can never carry a valid signature. The
self-built rosec-gnome-keyring stays marked broken pending upstream
changes; this -bin package matches the upstream AUR packaging.
---
 .../ro/rosec-gnome-keyring-bin/package.nix    | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-gnome-keyring-bin/package.nix

diff --git a/pkgs/by-name/ro/rosec-gnome-keyring-bin/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring-bin/package.nix
new file mode 100644
index 000000000000..e68776659dd2
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-gnome-keyring-bin/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rosec,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rosec-gnome-keyring-bin";
+
+  inherit (rosec) version;
+
+  src = fetchurl {
+    url = "https://github.com/jmylchreest/rosec/releases/download/v${finalAttrs.version}/rosec-provider-gnome-keyring-${finalAttrs.version}.wasm.tar.gz";
+    hash = "sha256-gvuFG6Gf5b7lO19502T6r7iKtXcn6CICR+Xl1BA/Dr0=";
+  };
+
+  sourceRoot = ".";
+
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 rosec_gnome_keyring.wasm $out/lib/rosec/providers/rosec_gnome_keyring.wasm
+    install -Dm644 rosec_gnome_keyring.wasm.policy.toml $out/lib/rosec/providers/rosec_gnome_keyring.wasm.policy.toml
+    install -Dm644 rosec_gnome_keyring.wasm.minisig $out/lib/rosec/providers/rosec_gnome_keyring.wasm.minisig
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GNOME keyring provider for rosec (prebuilt)";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.all;
+  };
+})
