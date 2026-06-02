From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/bashless: disable importd service
Date: Tue, 02 Jun 2026 01:29:10 +0000
Message-ID: <526951.patch.aeb9fa0d604c@nixpkgs.nixlore.dev>
In-Reply-To: <526951@nixpkgs.nixlore.dev>
References: <526951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526951/commits/aeb9fa0d604ce94cc49c4eac0fe5da6146b28a7a
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling `systemd.services.systemd-importd` as 'nixosTests.activation-bashless-closure.toplevel` and related tests are failing, as `bash` has become a dependency of the `systemd-importd` service unit.

Fixes: #526931
---
 nixos/modules/profiles/bashless.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
index 501563b97b3d..0b68a788fc91 100644
--- a/nixos/modules/profiles/bashless.nix
+++ b/nixos/modules/profiles/bashless.nix
@@ -37,6 +37,8 @@
   services.logrotate.enable = lib.mkDefault false;
   # The resize helper pulls in bash
   services.lvm.resizeHelper.enable = false;
+  # Relies on gnupg. gnupg pulls in pinentry-gtk2 by default. pinentry-gtk2 has multiple dependencies that pull-in bash
+  systemd.services.systemd-importd.enable = false;
 
   # Check that the system does not contain a Nix store path that contains the
   # string "bash".
