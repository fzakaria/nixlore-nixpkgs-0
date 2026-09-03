From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] rosec-bitwarden-sm-bin: init at 0.0.34
Date: Thu, 03 Sep 2026 10:55:02 +0000
Message-ID: <559492.patch.87d4a6716db2@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/87d4a6716db20a0679bfb4765e6998ea2cf6ed45
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a prebuilt variant of the Bitwarden Secret Manager provider, fetching
the signed wasm bundle from the GitHub release. rosecd requires each
provider to ship a three-file bundle (.wasm + .wasm.policy.toml +
.wasm.minisig) and verifies the minisig against the keys embedded in the
daemon, so a package rebuilt from source can never carry a valid
signature. The self-built rosec-bitwarden-sm stays marked broken pending
upstream changes; this -bin package matches the upstream AUR packaging.
---
 .../ro/rosec-bitwarden-sm-bin/package.nix     | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-bitwarden-sm-bin/package.nix

diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm-bin/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm-bin/package.nix
new file mode 100644
index 000000000000..2e9d54c7d05e
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-bitwarden-sm-bin/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rosec,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rosec-bitwarden-sm-bin";
+
+  inherit (rosec) version;
+
+  src = fetchurl {
+    url = "https://github.com/jmylchreest/rosec/releases/download/v${finalAttrs.version}/rosec-provider-bitwarden-sm-${finalAttrs.version}.wasm.tar.gz";
+    hash = "sha256-3XgJKSWWWgNpnv4v2CkVNuHCcdsxYMSI5iygNtp2ZeQ=";
+  };
+
+  sourceRoot = ".";
+
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 rosec_bitwarden_sm.wasm $out/lib/rosec/providers/rosec_bitwarden_sm.wasm
+    install -Dm644 rosec_bitwarden_sm.wasm.policy.toml $out/lib/rosec/providers/rosec_bitwarden_sm.wasm.policy.toml
+    install -Dm644 rosec_bitwarden_sm.wasm.minisig $out/lib/rosec/providers/rosec_bitwarden_sm.wasm.minisig
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bitwarden Secret Manager provider for rosec (prebuilt)";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.all;
+  };
+})
