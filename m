From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rekor-tiles: init at 2.4.2
Date: Thu, 02 Jul 2026 14:08:28 +0000
Message-ID: <537816.patch.6e2c477e61cb@nixpkgs.nixlore.dev>
In-Reply-To: <537816@nixpkgs.nixlore.dev>
References: <537816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537816/commits/6e2c477e61cb664a66ee0f6ef34e4d44727dc8ff
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rekor-tiles/package.nix | 63 +++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/re/rekor-tiles/package.nix

diff --git a/pkgs/by-name/re/rekor-tiles/package.nix b/pkgs/by-name/re/rekor-tiles/package.nix
new file mode 100644
index 000000000000..1223e2c8ce8b
--- /dev/null
+++ b/pkgs/by-name/re/rekor-tiles/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "rekor-tiles";
+  version = "2.4.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "sigstore";
+    repo = "rekor-tiles";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ToeOm0amC8RdFJaRpPMsr/oVLBzHr4ECdiUILHd1Pn4=";
+  };
+  vendorHash = "sha256-vkfMGi9HtkzxkuCVI/HAmVqSe0UTtSC3AFayPvaJp44=";
+
+  subPackages = [
+    "cmd/rekor-server/aws"
+    "cmd/rekor-server/gcp"
+    "cmd/rekor-server/gcpcloudsql"
+    "cmd/rekor-server/posix"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X sigs.k8s.io/release-utils/version.gitVersion=v${finalAttrs.version}"
+    "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    for bin in aws gcp gcpcloudsql posix; do
+      mv "$GOPATH/bin/$bin" "$out/bin/rekor-server-$bin"
+    done
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/rekor-server-gcp";
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "(v2) Signature Transparency Log designed for ease of use, low cost, and minimal maintenance.";
+    homepage = "https://github.com/sigstore/rekor-tiles";
+    changelog = "https://github.com/sigstore/rekor-tiles/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ andrewzah ];
+  };
+})
