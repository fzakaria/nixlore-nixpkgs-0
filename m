From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: Set HOME for unprivileged daemon
Date: Tue, 04 Aug 2026 15:03:03 +0000
Message-ID: <549175.patch.dfca7cafbbe1@nixpkgs.nixlore.dev>
In-Reply-To: <549175@nixpkgs.nixlore.dev>
References: <549175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549175/commits/dfca7cafbbe14c4d6ccf142eb80d55e2f7cccc5c
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues with fetching from substituter while running with an
unprivileged daemon.

Using the StateDirectory instead of CacheDirectory here since it is
unclear what Nix will store there in the future.
---
 nixos/modules/services/system/nix-daemon.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 97a5752bd35c..ab799c778a34 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -102,10 +102,14 @@ in
         systemd.services.nix-daemon = {
           # Nix assumes it should use `daemon` if it isn't root, so we have to set `NIX_REMOTE` anyway
           environment.NIX_REMOTE = "local?use-roots-daemon=true";
+          # Nix wants a HOME it can access to cache substituter contents, among other things.
+          environment.HOME = "%S/nix-daemon";
           serviceConfig = {
             User = cfg.daemonUser;
             Group = cfg.daemonGroup;
 
+            StateDirectory = "nix-daemon";
+
             # Empty string needed to disable old Exec
             ExecStart = [
               ""
