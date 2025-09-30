From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/podman: Create user 'containers'
Date: Tue, 30 Sep 2025 09:03:42 +0000
Message-ID: <447424.patch.e95a85fac64a@nixpkgs.nixlore.dev>
In-Reply-To: <447424@nixpkgs.nixlore.dev>
References: <447424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447424/commits/e95a85fac64a082f1426817f9c9d96751452cf70
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This user is required by podman for running containers with
--userns=auto: It uses it acquire the necessary subuid ranges from.

See https://docs.podman.io/en/latest/markdown/podman-run.1.html#userns-mode

Without it, running a rootful --userns=auto results in:
ERRO[0002] Cannot find mappings for user "containers": no subuid ranges found for user "containers" in /etc/subuid

Fixes #444449.
---
 nixos/modules/virtualisation/podman/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index b6ab82b1acb5..a33a7ff2a3c0 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -315,6 +315,15 @@ in
 
       users.groups.podman = { };
 
+      # User 'containers' is required by podman when running in rootful mode with --userns=auto
+      users.users.containers = {
+        isSystemUser = true;
+        autoSubUidGidRange = true;
+        description = "User required by podman to get subuids from.";
+        group = "containers";
+      };
+      users.groups.containers = { };
+
       assertions = [
         {
           assertion = cfg.dockerCompat -> !config.virtualisation.docker.enable;
