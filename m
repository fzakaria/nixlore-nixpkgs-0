From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd/tmpfiles: add provision.conf
Date: Fri, 16 Jan 2026 20:51:42 +0000
Message-ID: <480807.patch.0b03265421f1@nixpkgs.nixlore.dev>
In-Reply-To: <480807@nixpkgs.nixlore.dev>
References: <480807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480807/commits/0b03265421f1cc065667afd4d0b3e142d0ae46ee
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds some credentials for provisioning a server with files

this provisions:
* the root user's ssh key from the ssh.authorized_keys.root credential
* /etc/hosts from the network.hosts credential
* creates a dropin in /etc/motd.d from the login.motd credential
* and a dropin in /etc/issue.d from the logging.issue credential

The last two drop-ins are not being picked up by NixOS at the moment
but we can add them in follow-up PR
---
 nixos/modules/system/boot/systemd/tmpfiles.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 6c94f7dcfbd1..1f763cb289f9 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -321,6 +321,7 @@ in
         ln -s "${systemd}/example/tmpfiles.d/home.conf"
         ln -s "${systemd}/example/tmpfiles.d/journal-nocow.conf"
         ln -s "${systemd}/example/tmpfiles.d/portables.conf"
+        ln -s "${systemd}/example/tmpfiles.d/provision.conf"
         ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
