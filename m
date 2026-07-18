From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/tmpfiles: add provision.conf
Date: Sat, 18 Jul 2026 21:48:50 +0000
Message-ID: <543333.patch.7b036eca6f32@nixpkgs.nixlore.dev>
In-Reply-To: <543333@nixpkgs.nixlore.dev>
References: <543333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543333/commits/7b036eca6f321714184db4e2b849f86da1066150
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
index 631a02645d9b..1c3ecf6784eb 100644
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
