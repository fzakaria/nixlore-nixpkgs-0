From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/70] users-groups: use loginctl from configured systemctl
Date: Wed, 12 Nov 2025 18:03:03 +0000
Message-ID: <460995.patch.ac476b9cbcd0@nixpkgs.nixlore.dev>
In-Reply-To: <460995@nixpkgs.nixlore.dev>
References: <460995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460995/commits/ac476b9cbcd009c7396163a63cf4b125c78e236c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a user has configured a different systemd package,
linger-users.service should respect that and use the provided loginctl
executable rather than the one from the default nixpkgs package.
---
 nixos/modules/config/users-groups.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 6cde632c3c52..98966fc1a7cb 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -927,10 +927,10 @@ in
             done
 
             if (( ''${#nonLingeringUserNames[*]} > 0 )); then
-                ${pkgs.systemd}/bin/loginctl disable-linger "''${nonLingeringUserNames[@]}"
+                ${config.systemd.package}/bin/loginctl disable-linger "''${nonLingeringUserNames[@]}"
             fi
             if (( ''${#lingeringUserNames[*]} > 0 )); then
-                ${pkgs.systemd}/bin/loginctl enable-linger "''${lingeringUserNames[@]}"
+                ${config.systemd.package}/bin/loginctl enable-linger "''${lingeringUserNames[@]}"
             fi
           '';
 
