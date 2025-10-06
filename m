From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/jenkins: Enable MountAPIVFS hardening in service config
Date: Mon, 06 Oct 2025 18:29:42 +0000
Message-ID: <449222.patch.01a263c29ac6@nixpkgs.nixlore.dev>
In-Reply-To: <449222@nixpkgs.nixlore.dev>
References: <449222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449222/commits/01a263c29ac63aef0d6bac2afb59213fe400d5db
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setting is already implied by others, but add it for completeness
as well. For documentation see
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#MountAPIVFS=

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/continuous-integration/jenkins/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 8b44dfb83335..8ec7c972436b 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -261,6 +261,7 @@ in
         CapabilityBoundingSet = "";
         LockPersonality = true;
         # MemoryDenyWriteExecute = false;   Breaks execution;
+        MountAPIVFS = true;
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateMounts = true;
