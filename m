From: "Maxim Skokov" <skokovmaksimevg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium-cni: init at 1.20.4
Date: Mon, 16 Nov 2026 19:28:46 +0000
Message-ID: <589134.patch.85156e8812b0@nixpkgs.nixlore.dev>
In-Reply-To: <589134@nixpkgs.nixlore.dev>
References: <589134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589134/commits/85156e8812b0a5ef70b53d1e8ea247868ef05334
X-GitHub-Login: maxskokov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cilium-cni/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ci/cilium-cni/package.nix

diff --git a/pkgs/by-name/ci/cilium-cni/package.nix b/pkgs/by-name/ci/cilium-cni/package.nix
new file mode 100644
index 000000000000..5e8b1387c0be
--- /dev/null
+++ b/pkgs/by-name/ci/cilium-cni/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cilium-cni";
+  version = "1.20.4";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "cilium";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VA9b7KuLlyVsI1gON6oXm0s/JTKED9wHGGJ1cMeOVJI=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "plugins/cilium-cni" ];
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = 0;
+
+  tags = [ "osusergo" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/cilium/cilium/pkg/version.ciliumVersion=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Cilium CNI plugin";
+    homepage = "https://github.com/cilium/cilium";
+    changelog = "https://github.com/cilium/cilium/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "cilium-cni";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.maxskokov ];
+  };
+})
