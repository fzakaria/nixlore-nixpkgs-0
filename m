From: "Pradip Caulagi" <caulagi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcp-nuke: init at 1.11.6
Date: Thu, 26 Feb 2026 13:10:47 +0000
Message-ID: <494362.patch.0bd86cd5c2a2@nixpkgs.nixlore.dev>
In-Reply-To: <494362@nixpkgs.nixlore.dev>
References: <494362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494362/commits/0bd86cd5c2a29ee6bed7689601830917f645b856
X-GitHub-Login: caulagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcp-nuke/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcp-nuke/package.nix

diff --git a/pkgs/by-name/gc/gcp-nuke/package.nix b/pkgs/by-name/gc/gcp-nuke/package.nix
new file mode 100644
index 000000000000..4530190a6a1e
--- /dev/null
+++ b/pkgs/by-name/gc/gcp-nuke/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gcp-nuke";
+  version = "1.11.6";
+
+  src = fetchFromGitHub {
+    owner = "ekristen";
+    repo = "gcp-nuke";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N/17XrIrfZJkcOov/HHzs6zFMSANkg8P/Clxpv2+ako=";
+  };
+
+  vendorHash = "sha256-ENshRfJO4ajMs6AsEWCWjQ6YOQFPrw5IcHhOeKdjtSA=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/ekristen/gcp-nuke/pkg/common.VERSION=v${finalAttrs.version}"
+    "-X=github.com/ekristen/gcp-nuke/pkg/common.SUMMARY=v${finalAttrs.version}"
+  ];
+
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  postInstallCheck = ''
+    $out/bin/gcp-nuke resource-types | grep -q "."
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Remove all resources from a GCP Project";
+    homepage = "https://github.com/ekristen/gcp-nuke";
+    changelog = "https://github.com/ekristen/gcp-nuke/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "gcp-nuke";
+    maintainers = with lib.maintainers; [ caulagi ];
+  };
+})
