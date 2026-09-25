From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sysusers: fix group membership for non-static UIDs
Date: Fri, 25 Sep 2026 14:58:16 +0000
Message-ID: <566883.patch.b96e12f59df6@nixpkgs.nixlore.dev>
In-Reply-To: <566883@nixpkgs.nixlore.dev>
References: <566883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566883/commits/b96e12f59df671b906d97c40d5944ae28aa15428
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-sysusers does not read group memberships from the syntax
`/path:gid`, and is not documented as such in sysusers.d(5), so we
should not emit sysusers configuration that uses this syntax. Instead,
we can ensure group membership is correct by emitting `m` lines.
---
 nixos/modules/system/boot/systemd/sysusers.nix | 18 ++++++++++++++++--
 nixos/tests/systemd-sysusers-immutable.nix     |  1 +
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index daac975e1c96..b3b6306eea82 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -21,9 +21,13 @@ let
       lib.mapAttrsToList (
         username: opts:
         let
-          uid = if opts.uid == null then "/var/lib/nixos/uid/${username}" else toString opts.uid;
+          # systemd-sysusers does not split "uid:group" when the UID is a path,
+          # so a ":group" suffix would become part of the path and the marker
+          # file would never be read. The group is set with an "m" line below.
+          id =
+            if opts.uid == null then "/var/lib/nixos/uid/${username}" else "${toString opts.uid}:${opts.group}";
         in
-        ''u ${username} ${uid}:${opts.group} "${opts.description}" ${opts.home} ${utils.toShellPath opts.shell}''
+        ''u ${username} ${id} "${opts.description}" ${opts.home} ${utils.toShellPath opts.shell}''
       ) systemUsers
     )}
 
@@ -43,6 +47,16 @@ let
         groupname: opts: (lib.concatMapStrings (username: "m ${username} ${groupname}\n")) opts.members
       ) userCfg.groups
     )}
+    ${lib.concatStrings (
+      lib.mapAttrsToList (username: opts: "m ${username} ${opts.group}\n") (
+        lib.filterAttrs (
+          username: opts:
+          opts.uid == null
+          && opts.group != username
+          && !(lib.elem username (userCfg.groups.${opts.group}.members or [ ]))
+        ) systemUsers
+      )
+    )}
   '';
 
   immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
diff --git a/nixos/tests/systemd-sysusers-immutable.nix b/nixos/tests/systemd-sysusers-immutable.nix
index 857488a6cabd..1011e766552d 100644
--- a/nixos/tests/systemd-sysusers-immutable.nix
+++ b/nixos/tests/systemd-sysusers-immutable.nix
@@ -46,6 +46,7 @@ in
     with subtest("sysuser user is created"):
       print(machine.succeed("getent passwd sysuser"))
       assert machine.succeed("stat -c '%U' /sysuser") == "sysuser\n"
+      assert "wheel" in machine.succeed("id -nG sysuser").split(), "sysuser is not in its configured group"
       assert "${sysuserPassword}" in machine.succeed("getent shadow sysuser"), "sysuser user password is not correct"
 
     with subtest("Fail to add new user manually"):
