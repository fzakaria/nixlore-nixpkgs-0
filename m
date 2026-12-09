From: "levonk" <277861+levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] net-merge: init at 0.4.3
Date: Wed, 09 Dec 2026 15:51:51 +0000
Message-ID: <599890.patch.9eab0774adb6@nixpkgs.nixlore.dev>
In-Reply-To: <599890@nixpkgs.nixlore.dev>
References: <599890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599890/commits/9eab0774adb6192e538296feb057070a40bdf905
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin (SWE-2.1 Medium)
---
 pkgs/by-name/ne/net-merge/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ne/net-merge/package.nix

diff --git a/pkgs/by-name/ne/net-merge/package.nix b/pkgs/by-name/ne/net-merge/package.nix
new file mode 100644
index 000000000000..b6d46b9165e7
--- /dev/null
+++ b/pkgs/by-name/ne/net-merge/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "net-merge";
+  version = "0.4.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "net-merge";
+    repo = "net-merge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W8B6bTkcxN0Vk4xGq70t4DbbcjCqEwgNoZyIaULCo0M=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-dJTBLyA8Z7Grv1W9A3mKUfe20jJk+1XwnY7Eku2J5dg=";
+
+  subPackages = [ "cmd/net-merge" ];
+
+  env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then 1 else 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    go test -vet=off -p "$NIX_BUILD_CORES" ./...
+    runHook postCheck
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Use all your network adapters at once: balances connections across Wi-Fi, Ethernet and tethers";
+    homepage = "https://github.com/net-merge/net-merge";
+    changelog = "https://github.com/net-merge/net-merge/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ levonk ];
+    mainProgram = "net-merge";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
