From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/jenkins: Ensure proper permissions for cache directory
Date: Mon, 06 Oct 2025 18:29:38 +0000
Message-ID: <449222.patch.6cece348c416@nixpkgs.nixlore.dev>
In-Reply-To: <449222@nixpkgs.nixlore.dev>
References: <449222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449222/commits/6cece348c4165f46dac8c68d561140a6af88a9d8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/continuous-integration/jenkins/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index ef7f5ac613b8..012b91b18b5b 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -256,6 +256,7 @@ in
         StateDirectoryMode = "750";
         # For (possible) socket use
         RuntimeDirectory = "jenkins";
+        RuntimeDirectoryMode = "750";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
