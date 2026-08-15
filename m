From: "Brian McGillion" <brian.mcgillion@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/tmpfiles: only link portables.conf when portabled is built
Date: Sat, 15 Aug 2026 18:46:27 +0000
Message-ID: <553061.patch.6018eb7290e4@nixpkgs.nixlore.dev>
In-Reply-To: <553061@nixpkgs.nixlore.dev>
References: <553061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553061/commits/6018eb7290e4efbbae58baca5dd18d40b8fd4707
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd installs example/tmpfiles.d/portables.conf only when portabled is
enabled, but the default-tmpfiles package links it unconditionally. A system
whose systemd is built with withPortabled = false therefore gets a dangling
/etc/tmpfiles.d/portables.conf, and every systemd-tmpfiles run logs

  Failed to chase '/etc/tmpfiles.d/portables.conf': No such file or directory

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 nixos/modules/system/boot/systemd/tmpfiles.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index b43d91d58dd0..20c3fc23a9f1 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -322,7 +322,7 @@ in
         ln -s "${systemd}/example/tmpfiles.d/credstore.conf"
         ln -s "${systemd}/example/tmpfiles.d/home.conf"
         ln -s "${systemd}/example/tmpfiles.d/journal-nocow.conf"
-        ln -s "${systemd}/example/tmpfiles.d/portables.conf"
+        ${optionalString systemd.withPortabled ''ln -s "${systemd}/example/tmpfiles.d/portables.conf"''}
         ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
