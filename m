From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shellhub-agent: keep sessions alive across nixos-rebuild switch
Date: Tue, 19 May 2026 14:41:40 +0000
Message-ID: <521964.patch.246e5245c3a0@nixpkgs.nixlore.dev>
In-Reply-To: <521964@nixpkgs.nixlore.dev>
References: <521964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521964/commits/246e5245c3a01ae4d8507f29ad7e36405df822f7
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The agent's child SSH sessions inherit its cgroup, so any stop of
shellhub-agent.service kills the user's shell (and anything it runs)
under the default KillMode=control-group. Two paths trigger that stop
on nixos-rebuild switch: an explicit restart when the unit's store path
changes, and a cascade from Requires=local-fs.target, which NixOS stops
on every activation.

Set restartIfChanged = false and replace requires=[local-fs.target]
with wants=[local-fs.target] to preserve ordering without the cascade.

Trade-off: the running agent is no longer refreshed automatically;
systemctl restart shellhub-agent is needed to pick up a new version.
---
 nixos/modules/services/networking/shellhub-agent.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index ed9028327791..cf5dee66cd54 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -75,9 +75,13 @@ in
     systemd.services.shellhub-agent = {
       description = "ShellHub Agent";
 
+      restartIfChanged = false;
+
       wantedBy = [ "multi-user.target" ];
-      requires = [ "local-fs.target" ];
-      wants = [ "network-online.target" ];
+      wants = [
+        "local-fs.target"
+        "network-online.target"
+      ];
       after = [
         "local-fs.target"
         "network.target"
