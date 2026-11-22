From: "fire833" <kttpsy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nftables-exporter: add package
Date: Sun, 22 Nov 2026 20:53:25 +0000
Message-ID: <591842.patch.02f4e77e87ac@nixpkgs.nixlore.dev>
In-Reply-To: <591842@nixpkgs.nixlore.dev>
References: <591842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591842/commits/02f4e77e87acf257ce097a71b607a7f795f73e88
X-GitHub-Login: fire833
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-nftables-exporter/package.nix  | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-nftables-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-nftables-exporter/package.nix b/pkgs/by-name/pr/prometheus-nftables-exporter/package.nix
new file mode 100644
index 000000000000..ee10b0d421ce
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nftables-exporter/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nftables,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-nftables-exporter";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "metal-stack";
+    repo = "nftables-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q/W36S26/WHCKAxFlvP658a3dnqBHw9NRkX22xRaBBQ=";
+  };
+
+  vendorHash = "sha256-pc82Xub0FMVkwwohPvR+NNd77qGTiPYtOPmORLifjuY=";
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = 0;
+
+  # The nft path can still be overridden with `nft_location` in the config file.
+  postPatch = ''
+    substituteInPlace options.go \
+      --replace-fail '"/sbin/nft"' '"${lib.getExe nftables}"'
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/metal-stack/v.Version=${finalAttrs.version}"
+    "-X github.com/metal-stack/v.Revision=${finalAttrs.src.tag}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for nftables metrics";
+    homepage = "https://github.com/metal-stack/nftables-exporter";
+    changelog = "https://github.com/metal-stack/nftables-exporter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "nftables-exporter";
+    platforms = lib.platforms.linux;
+  };
+})
