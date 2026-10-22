From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: order linger-users after user creation
Date: Thu, 22 Oct 2026 17:24:33 +0000
Message-ID: <577464.patch.980eb2b71213@nixpkgs.nixlore.dev>
In-Reply-To: <577464@nixpkgs.nixlore.dev>
References: <577464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577464/commits/980eb2b71213ee454ae9ef5b62dfcfa41ed3333b
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linger-users.service was only ordered after systemd-logind.service, while
user creation runs as a unit of its own (systemd-sysusers.service, which
userborn.service aliases itself to). Both units are restarted in the same
switch transaction when the user list changes, so linger-users could win the
race and loginctl would fail with

  Failed to look up user <name>: No such process

The unit then hits its start limit, and anything that wants it stays down --
notably rootless containers started through virtualisation.oci-containers
with podman.user, which need the user manager that lingering provides.

Order linger-users after systemd-sysusers.service so lingering is only
applied once the accounts exist.
---
 nixos/modules/config/users-groups.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c1eeb8c74c87..17e4c57f4191 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -904,7 +904,10 @@ in
 
       systemd.services.linger-users = lib.mkIf cfg.manageLingering {
         wantedBy = [ "multi-user.target" ];
-        after = [ "systemd-logind.service" ];
+        after = [
+          "systemd-logind.service"
+          "systemd-sysusers.service"
+        ];
         requires = [ "systemd-logind.service" ];
 
         script =
