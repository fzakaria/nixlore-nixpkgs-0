From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anubis: make RuntimeDirectory instanced
Date: Mon, 25 Aug 2025 19:25:10 +0000
Message-ID: <436857.patch.e3ab7f3fa034@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857/commits/e3ab7f3fa0343e5ffa11d3696e0e796ad85937d7
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where when Anubis instance is restarted, due to
systemd cleaning up RuntimeDirectory, all other Anubis instances become
dead.
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 nixos/modules/services/networking/anubis.nix      | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index c3ea92ca29c8..e793968a5d59 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -134,6 +134,8 @@
 
 - The `services.postgresql` module now sets up a systemd unit `postgresql.target`. Depending on `postgresql.target` guarantees that postgres is in read-write mode and initial/ensure scripts were executed. Depending on `postgresql.service` only guarantees a read-only connection.
 
+- The `services.anubis.intances` now don't clean up parent directory. This fixes an issue where any Anubis instance restarting [nukes all other Anubis instances](https://github.com/TecharoHQ/anubis/issues/748). There's a [change upstream](https://github.com/TecharoHQ/anubis/blob/main/docs/docs/CHANGELOG.md#systemd-service-changes) that fixed this with a breaking change; to preserve backwards compatibility, this breaking change wasn't made.
+
 - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
 
 - `netbox-manage` script created by the `netbox` module no longer uses `sudo -u netbox` internally. It can be run as root and will change it's user to `netbox` using `runuser`
diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index d44619446b7c..af2f5c0dd694 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -289,6 +289,10 @@ in
               "anubis"
             else
               null;
+          # Since we use "/run/anubis" as a default RuntimeDirectory, multiple instances share the RuntimeDirectory.
+          # By default, when any instance is restarted, the RuntimeDirectory is nuked, breaking all other instances in
+          # the process. This setting ensures that both manual and automatic service restarts preserve parent directory.
+          RuntimeDirectoryPreserve = "yes";
 
           # hardening
           NoNewPrivileges = true;
