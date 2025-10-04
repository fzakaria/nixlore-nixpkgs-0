From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gerrit: Make sure state directory has proper permissions set
Date: Sat, 04 Oct 2025 10:12:22 +0000
Message-ID: <448496.patch.49cc0ce8a3ce@nixpkgs.nixlore.dev>
In-Reply-To: <448496@nixpkgs.nixlore.dev>
References: <448496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448496/commits/49cc0ce8a3cea7739eaaa4db874b5b142fcb6a3c
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 82bce5ae545d..b7aaf9963e79 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -226,6 +226,7 @@ in
         StandardInput = "socket";
         StandardOutput = "journal";
         StateDirectory = "gerrit";
+        StateDirectoryMode = "750";
         WorkingDirectory = "%S/gerrit";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
