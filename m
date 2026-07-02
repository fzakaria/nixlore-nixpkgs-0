From: "Ole Strohm" <ole@strohm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tracey: init at 1.4.0
Date: Thu, 02 Jul 2026 18:15:18 +0000
Message-ID: <537897.patch.9f6bde58823b@nixpkgs.nixlore.dev>
In-Reply-To: <537897@nixpkgs.nixlore.dev>
References: <537897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537897/commits/9f6bde58823b20642d38311e226761ccb034622e
X-GitHub-Login: OleStrohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracey/package.nix | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/tr/tracey/package.nix

diff --git a/pkgs/by-name/tr/tracey/package.nix b/pkgs/by-name/tr/tracey/package.nix
new file mode 100644
index 000000000000..7bf77da6eeb4
--- /dev/null
+++ b/pkgs/by-name/tr/tracey/package.nix
@@ -0,0 +1,77 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  gitUpdater,
+  git,
+  lib,
+  nodejs,
+  pnpmConfigHook,
+  pnpm,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tracey";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bearcove";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-S0uAAZpJrYp24ROMjGn3gcMjzzsBjOeICRO0qXXnmxg=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  cargoHash = "sha256-AUDBWCWXBdCUK3535RlFWsbUVH0Uws6DxqWzcfyZrJI=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit pname src;
+    sourceRoot = "${src.name}/crates/tracey/src/bridge/http/dashboard";
+    fetcherVersion = 3;
+    hash = "sha256-VppxlvJGqM+bJHAg/YwDq7/ZrfJt9fp1F9SZPEul0Vg=";
+  };
+  pnpmRoot = "crates/tracey/src/bridge/http/dashboard";
+
+  prePnpmInstall = ''
+    # Approve build scripts of dependencies that require it
+    pnpm config set --location=project --json allowBuilds '{ "esbuild": true, "@parcel/watcher": true }'
+  '';
+
+  #preBuild = ''
+  #  set -e
+  #  pushd crates/tracey/src/bridge/http/dashboard
+  #  ls -la
+  #  pnpm approve-builds --all
+  #  popd
+  #'';
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI, Web, LSP, and MCP toolkit to measure spec coverage in Rust codebases";
+    homepage = "https://tracey.bearcove.eu/";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "tracey";
+    maintainers = with lib.maintainers; [
+      olestrohm
+    ];
+  };
+}
