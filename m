From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus,incus{,-lts}: add multi-platform incus-agent support
Date: Fri, 26 Sep 2025 16:12:34 +0000
Message-ID: <446389.patch.1368a8174d78@nixpkgs.nixlore.dev>
In-Reply-To: <446389@nixpkgs.nixlore.dev>
References: <446389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446389/commits/1368a8174d78a9e1c1cbe09a737bf7829352aad1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix |  1 +
 pkgs/by-name/in/incus/generic.nix      | 26 ++++++++++++++++++++++----
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 8d4ff2aae9a8..3a97f3993ed2 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -134,6 +134,7 @@ let
       INCUS_LXC_HOOK = "${cfg.lxcPackage}/share/lxc/hooks";
       INCUS_LXC_TEMPLATE_CONFIG = "${pkgs.lxcfs}/share/lxc/config";
       INCUS_USBIDS_PATH = "${pkgs.hwdata}/share/hwdata/usb.ids";
+      INCUS_AGENT_PATH = "${cfg.package}/share/agent";
       PATH = lib.mkForce serverBinPath;
     }
     (lib.mkIf (cfg.ui.enable) { "INCUS_UI" = cfg.ui.package; })
diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index 7e2f5affe07d..8082c909b00f 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -10,6 +10,7 @@
 {
   callPackage,
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   acl,
@@ -114,8 +115,25 @@ buildGoModule (finalAttrs: {
     substituteInPlace Makefile --replace-fail '. $(SPHINXENV) ; ' ""
     make doc-incremental
 
+    # build multiple binaries of incus-agent
+    build_incus_agent() {
+      GOOS="$1" GOARCH="$2" CGO_ENABLED=0 \
+      go build -ldflags="-s" -tags=agent,netgo \
+        -o "$out/share/agent/incus-agent.$1.$3" ./cmd/incus-agent
+    }
+    ${lib.optionalString stdenv.hostPlatform.isx86_64 ''
+      build_incus_agent linux   amd64  x86_64
+      build_incus_agent linux   386    i686
+      build_incus_agent windows amd64  x86_64
+      build_incus_agent windows 386    i686
+    ''}
+    ${lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      build_incus_agent linux   arm64 aarch64
+      build_incus_agent windows arm64 aarch64
+    ''}
+
     # build some static executables
-    make incus-agent incus-migrate
+    make incus-migrate
   '';
 
   # Disable tests requiring local operations
@@ -140,9 +158,9 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/incus completion zsh)
 
     mkdir -p $agent_loader/bin $agent_loader/etc/systemd/system $agent_loader/lib/udev/rules.d
-    cp internal/server/instance/drivers/agent-loader/incus-agent-setup $agent_loader/bin/
-    chmod +x $agent_loader/bin/incus-agent-setup
-    patchShebangs $agent_loader/bin/incus-agent-setup
+    cp internal/server/instance/drivers/agent-loader/incus-agent{,-setup} $agent_loader/bin/
+    chmod +x $agent_loader/bin/incus-agent{,-setup}
+    patchShebangs $agent_loader/bin/incus-agent{,-setup}
     cp internal/server/instance/drivers/agent-loader/systemd/incus-agent.service $agent_loader/etc/systemd/system/
     cp internal/server/instance/drivers/agent-loader/systemd/incus-agent.rules $agent_loader/lib/udev/rules.d/99-incus-agent.rules
     substituteInPlace $agent_loader/etc/systemd/system/incus-agent.service --replace-fail 'TARGET/systemd' "$agent_loader/bin"
