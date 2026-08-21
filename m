From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/jenkins: Limit access to the runtime directory to the owner
Date: Fri, 21 Aug 2026 23:35:00 +0000
Message-ID: <555238.patch.c495f7e51043@nixpkgs.nixlore.dev>
In-Reply-To: <555238@nixpkgs.nixlore.dev>
References: <555238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555238/commits/c495f7e51043dc6e11e30f94799454a087b7eb3f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime directory does not store any data which needs to be
accessible to the group (e.g. backup user). Thus, restrict the access to
the user.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/continuous-integration/jenkins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 3e5d1e3e86a3..6201d1e5c535 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -258,7 +258,7 @@ in
         StateDirectoryMode = "750";
         # For (possible) socket use
         RuntimeDirectory = "jenkins";
-        RuntimeDirectoryMode = "750";
+        RuntimeDirectoryMode = "700";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
