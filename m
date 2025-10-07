From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/pgadmin: Set ProtectProc to `invisble` in service config
Date: Tue, 07 Oct 2025 00:36:45 +0000
Message-ID: <449299.patch.3d4b08cd40ae@nixpkgs.nixlore.dev>
In-Reply-To: <449299@nixpkgs.nixlore.dev>
References: <449299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449299/commits/3d4b08cd40aeba3d5ed0aeaa50e4b7981c1ddab8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For documentation see
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/admin/pgadmin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index 7060f0960606..6c22555d953c 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -247,6 +247,7 @@ in
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
+        ProtectProc = "invisible";
         ProtectSystem = "full";
         RemoveIPC = true;
         RestrictAddressFamilies = [
