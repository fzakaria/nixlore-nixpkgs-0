From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus: avoid restart on switch for incus-startup
Date: Sat, 20 Sep 2025 20:05:48 +0000
Message-ID: <444760.patch.886fdecdc4bd@nixpkgs.nixlore.dev>
In-Reply-To: <444760@nixpkgs.nixlore.dev>
References: <444760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444760/commits/886fdecdc4bd8765fa0117aab51759862f061a14
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service exists to avoid extra instance restarts. While its dependencies
are slim, there are still some, so disable restartIfChanged to avoid any
switches from affecting instances.
---
 nixos/modules/virtualisation/incus.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 3b6b88766400..8d4ff2aae9a8 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -449,6 +449,9 @@ in
       requires = [ "incus.socket" ];
       wantedBy = config.systemd.services.incus.wantedBy;
 
+      # restarting this service will affect instances
+      restartIfChanged = false;
+
       serviceConfig = {
         ExecStart = "${incus-startup} start";
         ExecStop = "${incus-startup} stop";
