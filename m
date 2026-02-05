From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/netbird: fix signal server state directory
Date: Thu, 05 Feb 2026 18:03:58 +0000
Message-ID: <487367.patch.22ddd861a78d@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/22ddd861a78d504a425029a53f9c06925a56240a
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The signal server's RuntimeDirectory, StateDirectory, and
WorkingDirectory were incorrectly set to "netbird-mgmt" (copied from
the management module). Fix them to use "netbird-signal".
---
 nixos/modules/services/networking/netbird/signal.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
index 7063696f28ab..1c4819c0ac3c 100644
--- a/nixos/modules/services/networking/netbird/signal.nix
+++ b/nixos/modules/services/networking/netbird/signal.nix
@@ -107,9 +107,9 @@ in
         );
 
         Restart = "always";
-        RuntimeDirectory = "netbird-mgmt";
-        StateDirectory = "netbird-mgmt";
-        WorkingDirectory = "/var/lib/netbird-mgmt";
+        RuntimeDirectory = "netbird-signal";
+        StateDirectory = "netbird-signal";
+        WorkingDirectory = "/var/lib/netbird-signal";
 
         # hardening
         LockPersonality = true;
