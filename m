From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] nixos/top-level: fall back to distroId for config.networking.hostName read
Date: Tue, 07 Apr 2026 18:20:03 +0000
Message-ID: <507676.patch.40cc29f40c65@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/40cc29f40c65b837a8ba8488b0bc9e257506191c
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.networking.hostName is defined in tasks/network-interfaces.nix.
Guard the reads in the system.name default so top-level.nix works
without network-interfaces.nix loaded — e.g. for container profiles
that inherit host networking. Fall back to system.nixos.distroId,
matching misc/version.nix's DEFAULT_HOSTNAME in /etc/os-release.
---
 nixos/modules/system/activation/top-level.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index a9607773de48..c2276ca6d416 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -285,11 +285,15 @@ in
 
     system.name = mkOption {
       type = types.str;
-      default = if config.networking.hostName == "" then "unnamed" else config.networking.hostName;
+      default =
+        if (config.networking.hostName or config.system.nixos.distroId) == "" then
+          "unnamed"
+        else
+          config.networking.hostName or config.system.nixos.distroId;
       defaultText = literalExpression ''
-        if config.networking.hostName == ""
+        if (config.networking.hostName or config.system.nixos.distroId) == ""
         then "unnamed"
-        else config.networking.hostName;
+        else config.networking.hostName or config.system.nixos.distroId;
       '';
       description = ''
         The name of the system used in the {option}`system.build.toplevel` derivation.
