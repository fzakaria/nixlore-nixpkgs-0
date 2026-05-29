From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-discord: make registration file owned by mautrix-discord
Date: Fri, 29 May 2026 15:46:41 +0000
Message-ID: <525629.patch.5833020c50bd@nixpkgs.nixlore.dev>
In-Reply-To: <525629@nixpkgs.nixlore.dev>
References: <525629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525629/commits/5833020c50bd7864a2be6d1658cbc43d3e66d9e2
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of mautrix-discord-registration

The directory containing the registration file
(/var/lib/mautrix-discord) is declared as StateDirectory for a systemd
service with User=mautrix-discord and Group=mautrix-discord. It seems
that this causes systemd to occasionnaly changing the perms of
/var/lib/mautrix-discord (just the directory, not necessarily its
content) to 750 mautrix-discord:mautrix-discord. As a result, if synapse
is only in the mautrix-discord-registration group, it cannot traverse
the directory to the registration file and fails to start.

I have experienced this issue about once a month, every time when
nixos-rebuild switch restarts the service. (I have daily upgrades). I
am quite surprised that most of the time, the current module works, but
occasionnaly it breaks as I describe above. The documentation is quite
clear that it cannot work:

         Except  in  case  of  ConfigurationDirectory=, the innermost specified directories will be
         owned by the user and group specified in User= and Group=. If  the  specified  directories
         already  exist  and their owning user or group do not match the configured ones, all files
         and directories below the specified directories as well as the directories themselves will
         have their file ownership recursively changed to match what is configured. As an optimiza‐
         tion, if the specified directories are already owned by the right user  and  group,  files
         and directories below of them are left as-is, even if they do not match what is requested.
         The  innermost  specified  directories will have their access mode adjusted to the what is
         specified in RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=, LogsDirecto‐
         ryMode= and ConfigurationDirectoryMode=.

It might use to work sometimes because of the "as an optimization"
part.

This commit changes the registration file to be owned by mautrix-discord
instead of mautrix-discord-registration and synapse to be in the
mautrix-discord group. For backward compat with people who already have
a mautrix-discord-registration owned registration file, the
mautrix-discord-registration group is kept and synapse is still in this
group as well.
---
 nixos/modules/services/matrix/mautrix-discord.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
index f0796ca1df84..b8ae1b604e8e 100644
--- a/nixos/modules/services/matrix/mautrix-discord.nix
+++ b/nixos/modules/services/matrix/mautrix-discord.nix
@@ -378,6 +378,7 @@ in
     };
 
     users.groups.mautrix-discord = { };
+    # this group is only needed for installs before 26.05
     users.groups.mautrix-discord-registration = {
       members = lib.lists.optional config.services.matrix-synapse.enable "matrix-synapse";
     };
@@ -392,7 +393,10 @@ in
 
     systemd.services = {
       matrix-synapse = lib.mkIf cfg.registerToSynapse {
-        serviceConfig.SupplementaryGroups = [ "mautrix-discord-registration" ];
+        serviceConfig.SupplementaryGroups = [
+          "mautrix-discord"
+          "mautrix-discord-registration"
+        ];
         # Make synapse depend on the registration service when auto-registering
         wants = [ "mautrix-discord-registration.service" ];
         after = [ "mautrix-discord-registration.service" ];
@@ -472,14 +476,13 @@ in
           mv '${registrationFile}.tmp' '${registrationFile}'
 
           umask $old_umask
-          chown :mautrix-discord-registration '${registrationFile}'
           chmod 640 '${registrationFile}'
         '';
 
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
-          UMask = 27;
+          UMask = "027";
 
           User = "mautrix-discord";
           Group = "mautrix-discord";
@@ -536,6 +539,8 @@ in
           ProtectHostname = true;
           ProtectClock = true;
 
+          UMask = "027";
+
           SystemCallArchitectures = "native";
           SystemCallErrorNumber = "EPERM";
           SystemCallFilter = "@system-service";
