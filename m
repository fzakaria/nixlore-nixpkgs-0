From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: add network-online.target to ollama-model-loader.service
Date: Tue, 16 Sep 2025 09:18:47 +0000
Message-ID: <443374.patch.5bdecea140af@nixpkgs.nixlore.dev>
In-Reply-To: <443374@nixpkgs.nixlore.dev>
References: <443374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443374/commits/5bdecea140af91896fdf31ddef70183a94b12765
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should avoid the service failing to start after switching to a new
configuration because the network service was restarted.
---
 nixos/modules/services/misc/ollama.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index d6de23fe4c40..6c45952b8ce7 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -270,7 +270,11 @@ in
         "multi-user.target"
         "ollama.service"
       ];
-      after = [ "ollama.service" ];
+      wants = [ "network-online.target" ];
+      after = [
+        "ollama.service"
+        "network-online.target"
+      ];
       bindsTo = [ "ollama.service" ];
       environment = config.systemd.services.ollama.environment;
       serviceConfig = {
