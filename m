From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egctl: init at 1.5.1
Date: Sat, 26 Jul 2025 16:43:27 +0000
Message-ID: <428636.patch.2513c4b74a35@nixpkgs.nixlore.dev>
In-Reply-To: <428636@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636/commits/2513c4b74a3511d0307c5e2953f3fef1c7788e86
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egctl/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/eg/egctl/package.nix

diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
new file mode 100644
index 000000000000..421be11a2cc1
--- /dev/null
+++ b/pkgs/by-name/eg/egctl/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "egctl";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "envoyproxy";
+    repo = "gateway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-glOnAnNuefdTq4BOd1NKpsadrWEqVOOc18jPx7lEwEQ=";
+  };
+
+  vendorHash =
+    if stdenv.buildPlatform.isDarwin then
+      "sha256-GoaucckTuJIvaq1/3R1rPDr3Nm8q27OICisomKXYJ28="
+    else
+      "sha256-+RTnsUg2LNSQ6pB99ikAKxd3q6IRhp2LHdBznYrHm4o=";
+
+  subPackages = [
+    "cmd/egctl"
+    "internal/cmd/egctl"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/envoyproxy/gateway/internal/cmd/version.envoyGatewayVersion=v${finalAttrs.version}"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/egctl completion bash >egctl.bash
+    $out/bin/egctl completion fish >egctl.fish
+    $out/bin/egctl completion zsh >egctl.zsh
+    installShellCompletion egctl.{bash,fish,zsh}
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "egctl version --remote=false";
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Command-line utility for operating Envoy Gateway";
+    homepage = "https://gateway.envoyproxy.io";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.maxbrunet ];
+    mainProgram = "egctl";
+  };
+})
