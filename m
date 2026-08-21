From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/jenkins: Set up dedicated PID namespace
Date: Fri, 21 Aug 2026 23:34:57 +0000
Message-ID: <555238.patch.91f270d212a8@nixpkgs.nixlore.dev>
In-Reply-To: <555238@nixpkgs.nixlore.dev>
References: <555238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555238/commits/91f270d212a831786113bd147f752a482262ec09
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#PrivatePIDs=

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/continuous-integration/jenkins/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 7b76c5f3610f..2a46ab410610 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -267,6 +267,7 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateMounts = true;
+        PrivatePIDs = true;
         PrivateTmp = true;
         PrivateUsers = true;
         ProcSubset = "pid";
