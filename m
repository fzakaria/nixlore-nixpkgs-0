From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 format
Date: Tue, 02 Jun 2026 18:46:44 +0000
Message-ID: <527250.patch.15d1ca216885@nixpkgs.nixlore.dev>
In-Reply-To: <527250@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250/commits/15d1ca216885e90e77dfe07f2d274aac16a5bb7c
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's plugin.yaml uses platformCommand with pre-built
platform-specific binary names (e.g. untt-linux-amd64) and
platformHooks referencing install scripts. The nixpkgs derivation
builds from source and installs a single `untt` binary, so the
pre-built paths never exist and helm cannot locate the plugin
entrypoint.

Apply a patch file to replace each platformCommand entry's binary
path with $HELM_PLUGIN_DIR/untt and drop the platformHooks section
entirely.

Assisted-by: Claude Sonnet 4.6
Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
---
 .../cluster/helm/plugins/helm-unittest.nix    |  5 +-
 ...ml-platformCommand-use-source-binary.patch | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/plugin-yaml-platformCommand-use-source-binary.patch

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 92ba7b5ddf05..51de724dea0c 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -22,10 +22,7 @@ buildGoModule {
 
   vendorHash = "sha256-4ckjM520MGYb64LbjYURe7AIScm4aGbj81rGKSSYaAo=";
 
-  # NOTE: Remove the install and upgrade hooks.
-  postPatch = ''
-    sed -i '/^hooks:/,+2 d' plugin.yaml
-  '';
+  patches = [ ./plugin-yaml-platformCommand-use-source-binary.patch ];
 
   postInstall = ''
     install -dm755 $out/helm-unittest
diff --git a/pkgs/applications/networking/cluster/helm/plugins/plugin-yaml-platformCommand-use-source-binary.patch b/pkgs/applications/networking/cluster/helm/plugins/plugin-yaml-platformCommand-use-source-binary.patch
new file mode 100644
index 000000000000..310baaa28eda
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/plugin-yaml-platformCommand-use-source-binary.patch
@@ -0,0 +1,51 @@
+--- a/plugin.yaml
++++ b/plugin.yaml
+@@ -6,41 +6,22 @@
+ platformCommand:
+   - os: linux
+     arch: amd64
+-    command: "$HELM_PLUGIN_DIR/untt-linux-amd64"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: linux
+     arch: arm64
+-    command: "$HELM_PLUGIN_DIR/untt-linux-arm64"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: linux
+     arch: ppc64le
+-    command: "$HELM_PLUGIN_DIR/untt-linux-ppc64le"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: linux
+     arch: s390x
+-    command: "$HELM_PLUGIN_DIR/untt-linux-s390x"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: darwin
+     arch: amd64
+-    command: "$HELM_PLUGIN_DIR/untt-macos-amd64"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: darwin
+     arch: arm64
+-    command: "$HELM_PLUGIN_DIR/untt-macos-arm64"
++    command: "$HELM_PLUGIN_DIR/untt"
+   - os: windows
+     arch: amd64
+     command: "$HELM_PLUGIN_DIR\\untt-windows-amd64.exe"
+-platformHooks:
+-  install:
+-    - command: "$HELM_PLUGIN_DIR/install-binary.sh"
+-    - os: windows
+-      command: "powershell.exe"
+-      args: 
+-        - -ExecutionPolicy 
+-        - Bypass 
+-        - -File 
+-        - "$HELM_PLUGIN_DIR\\install-binary.ps1"
+-  update:
+-    - command: "$HELM_PLUGIN_DIR/install-binary.sh"
+-    - os: windows
+-      command: "powershell.exe" 
+-      args: 
+-        - -ExecutionPolicy 
+-        - Bypass 
+-        - -File 
+-        - "$HELM_PLUGIN_DIR\\install-binary.ps1"
+\ No newline at end of file
