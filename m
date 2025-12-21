From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/keyd: fix service for 2.6.0
Date: Sun, 21 Dec 2025 03:15:39 +0000
Message-ID: <472863.patch.bc3bc4cc5564@nixpkgs.nixlore.dev>
In-Reply-To: <472863@nixpkgs.nixlore.dev>
References: <472863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472863/commits/bc3bc4cc556472deedc43214d9e32a2fed5687a7
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without removing both of these, the service will fail to set the
scheduler and exit on startup.

I couldn't get `CapabilityBoundingSet` to work, so I removed it,
but it seems like it should be possible to fix this without doing that,
it just isn't worth it to me.
---
 nixos/modules/services/hardware/keyd.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index 795a640b791e..0dce1404306d 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -152,7 +152,6 @@ in
         RuntimeDirectory = "keyd";
 
         # Hardening
-        CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
         DeviceAllow = [
           "char-input rw"
           "/dev/uinput rw"
@@ -170,7 +169,6 @@ in
         ProtectKernelTunables = true;
         ProtectControlGroups = true;
         MemoryDenyWriteExecute = true;
-        RestrictRealtime = true;
         LockPersonality = true;
         ProtectProc = "invisible";
         SystemCallFilter = [
