From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: 6.17.0 -> 6.18.0
Date: Fri, 31 Oct 2025 15:37:27 +0000
Message-ID: <457279.patch.e2016ca6f846@nixpkgs.nixlore.dev>
In-Reply-To: <457279@nixpkgs.nixlore.dev>
References: <457279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457279/commits/e2016ca6f846a3bc822852b925c30ea0d648870d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v6.18.0
---
 pkgs/by-name/in/incus/generic.nix | 9 +++++++++
 pkgs/by-name/in/incus/package.nix | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index 8082c909b00f..364d4a7017a1 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -158,7 +158,16 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/incus completion zsh)
 
     mkdir -p $agent_loader/bin $agent_loader/etc/systemd/system $agent_loader/lib/udev/rules.d
+  ''
+  + lib.optionalString (lib.versionOlder finalAttrs.version "6.18") ''
     cp internal/server/instance/drivers/agent-loader/incus-agent{,-setup} $agent_loader/bin/
+  ''
+  + lib.optionalString (lib.versionAtLeast finalAttrs.version "6.18") ''
+    # the agent_loader output is used by virtualisation.incus.agent
+    cp internal/server/instance/drivers/agent-loader/incus-agent-linux $agent_loader/bin/incus-agent
+    cp internal/server/instance/drivers/agent-loader/incus-agent-setup-linux $agent_loader/bin/incus-agent-setup
+  ''
+  + ''
     chmod +x $agent_loader/bin/incus-agent{,-setup}
     patchShebangs $agent_loader/bin/incus-agent{,-setup}
     cp internal/server/instance/drivers/agent-loader/systemd/incus-agent.service $agent_loader/etc/systemd/system/
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 91998acb2f21..b170d0f2b26f 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  hash = "sha256-QtsdKXgf995FzMxSHYz8LupECeRA2nriz9Bb3S0epKY=";
-  version = "6.17.0";
-  vendorHash = "sha256-5BQFoiutNuvFu+oA3ZpD8w8qtrf7l/B5b3eHwSEfzBU=";
+  hash = "sha256-XJp0Loaj3FFygyiIkSaMl4T0KmkNt7xtyU4nz++6yHs=";
+  version = "6.18.0";
+  vendorHash = "sha256-ySNeO06x8FzCH29EHbO3/ASVNSXTviyeULFrVoQwxcw=";
   patches = [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
