From: "Klaus Frank" <git@frank.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p2pool.sock: Harden control socket permissions
Date: Mon, 30 Nov 2026 16:52:03 +0000
Message-ID: <595662.patch.e07dc40e686b@nixpkgs.nixlore.dev>
In-Reply-To: <595662@nixpkgs.nixlore.dev>
References: <595662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595662/commits/e07dc40e686bb72acd28a979816da39c3a23f295
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too wide permissions allow unprivileged users to take control

The control socket was created with world read/write permissions which allows any service/user to take control. Which defeats the purpose of having a dedicated group for this service. Only users which are in the p2pool group should be able to access the socket.
---
 nixos/modules/services/networking/p2pool.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
index 15bcbe22b17d..c6761ac25ea0 100644
--- a/nixos/modules/services/networking/p2pool.nix
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -164,8 +164,14 @@ in
         SocketGroup = "p2pool";
         ListenFIFO = "/run/p2pool/p2pool.control";
         RemoveOnStop = true;
-        DirectoryMode = "0755";
-        SocketMode = "0666";
+        DirectoryMode = "0750";
+        SocketMode = "0660";
+        # Workaround to: https://github.com/systemd/systemd/issues/4125
+        User = "p2pool";
+        Group = "p2pool";
+        ExecStartPre = "/run/current-system/sw/bin/true";
+        RuntimeDirectory = "p2pool";
+        RuntimeDirectoryMode = "0750";
       };
     };
 
