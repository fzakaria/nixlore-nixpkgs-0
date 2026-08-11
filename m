From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: relax hardening for localthings custom component
Date: Tue, 11 Aug 2026 19:58:47 +0000
Message-ID: <551597.patch.1d82afab3e09@nixpkgs.nixlore.dev>
In-Reply-To: <551597@nixpkgs.nixlore.dev>
References: <551597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551597/commits/1d82afab3e090e80e6d348550e8172355694b2f7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/home-automation/home-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 173d50b76c66..ba5975bb6b5b 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -287,6 +287,10 @@ let
     # Components that require access to cec devices (/dev/cec*)
     "hdmi_cec"
   ];
+  componentsWritingExecutableMemory = [
+    # Custom components, maintained manually
+    "localthings"
+  ];
 in
 {
   imports = [
@@ -1041,7 +1045,7 @@ in
             ];
           DevicePolicy = "closed";
           LockPersonality = true;
-          MemoryDenyWriteExecute = true;
+          MemoryDenyWriteExecute = !(any useComponent componentsWritingExecutableMemory);
           NoNewPrivileges = true;
           PrivateTmp = true;
           PrivateUsers = false; # prevents gaining capabilities in the host namespace
