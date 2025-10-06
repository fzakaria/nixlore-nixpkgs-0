From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Mon, 06 Oct 2025 20:53:44 +0000
Message-ID: <449251.patch.ba79cfe17ca0@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251/commits/ba79cfe17ca05ed636d48f79628e640db244a7dd
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The creation of user home directories was previously handled by an
activation script. This could lead to a race condition where home
directories were created in the /home mountpoint directory before the
/home filesystem was mounted.

This commit refactors this logic to use `systemd-tmpfiles` instead.
A `tmpfiles.d` rule is now generated for each user with `createHome = true`.
`systemd-tmpfiles` runs after filesystems are mounted, which resolves
the race condition.

This approach is based on the original work by John Soo in #223932

Co-authored-by: John Soo <john.soo@arista.com>
---
 nixos/modules/config/update-users-groups.pl | 7 -------
 nixos/modules/config/users-groups.nix       | 6 ++++--
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 0d192ae04073..303f16b90483 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -231,13 +231,6 @@ foreach my $u (@{$spec->{users}}) {
         }
     }
 
-    # Ensure home directory incl. ownership and permissions.
-    if ($u->{createHome} and !$is_dry) {
-        make_path($u->{home}, { mode => 0755 }) if ! -e $u->{home};
-        chown $u->{uid}, $u->{gid}, $u->{home};
-        chmod oct($u->{homeMode}), $u->{home};
-    }
-
     if (defined $u->{hashedPasswordFile}) {
         if (-e $u->{hashedPasswordFile}) {
             $u->{hashedPassword} = read_file($u->{hashedPasswordFile});
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 59f1b44483df..9ad59f2afad8 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -637,8 +637,6 @@ let
           group
           description
           home
-          homeMode
-          createHome
           isSystemUser
           password
           hashedPasswordFile
@@ -893,6 +891,10 @@ in
         else
           ""; # keep around for backwards compatibility
 
+      systemd.tmpfiles.rules = lib.mapAttrsToList (
+        _: user: "d '${user.home}' ${user.homeMode} ${user.name} ${user.group} - -"
+      ) (lib.filterAttrs (_: user: user.createHome && user.enable) cfg.users);
+
       systemd.services.linger-users = lib.mkIf ((length lingeringUsers) > 0) {
         wantedBy = [ "multi-user.target" ];
         after = [ "systemd-logind.service" ];
