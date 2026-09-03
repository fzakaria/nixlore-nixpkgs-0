From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] rosec-bitwarden-pm-bin: init at 0.0.34
Date: Thu, 03 Sep 2026 10:55:01 +0000
Message-ID: <559492.patch.8670cfd88dc2@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/8670cfd88dc2928b365c79f5bea4c44acc5f4e88
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a prebuilt variant of the Bitwarden Personal provider, fetching the
signed wasm bundle from the GitHub release. rosecd requires each provider
to ship a three-file bundle (.wasm + .wasm.policy.toml + .wasm.minisig)
and verifies the minisig against the keys embedded in the daemon, so a
package rebuilt from source can never carry a valid signature. The
self-built rosec-bitwarden-pm stays marked broken pending upstream
changes; this -bin package matches the upstream AUR packaging.
---
 .../ro/rosec-bitwarden-pm-bin/package.nix     | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec-bitwarden-pm-bin/package.nix

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm-bin/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm-bin/package.nix
new file mode 100644
index 000000000000..7c987638f216
--- /dev/null
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm-bin/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rosec,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rosec-bitwarden-pm-bin";
+
+  inherit (rosec) version;
+
+  src = fetchurl {
+    url = "https://github.com/jmylchreest/rosec/releases/download/v${finalAttrs.version}/rosec-provider-bitwarden-pm-${finalAttrs.version}.wasm.tar.gz";
+    hash = "sha256-EqkoCbsEfg3HPX2Si+67EhoI2ivoayx7LPVZSScoVQA=";
+  };
+
+  sourceRoot = ".";
+
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 rosec_bitwarden_pm.wasm $out/lib/rosec/providers/rosec_bitwarden_pm.wasm
+    install -Dm644 rosec_bitwarden_pm.wasm.policy.toml $out/lib/rosec/providers/rosec_bitwarden_pm.wasm.policy.toml
+    install -Dm644 rosec_bitwarden_pm.wasm.minisig $out/lib/rosec/providers/rosec_bitwarden_pm.wasm.minisig
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bitwarden (Personal) provider for rosec (prebuilt)";
+    homepage = "https://github.com/jmylchreest/rosec";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mikilio ];
+    platforms = lib.platforms.all;
+  };
+})
