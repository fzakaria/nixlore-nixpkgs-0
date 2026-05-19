From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-enter: unset HOSTNAME and NIX_REMOTE to not confuse system or use the ISOs nix daemon
Date: Tue, 19 May 2026 23:00:26 +0000
Message-ID: <522097.patch.5563d930fa96@nixpkgs.nixlore.dev>
In-Reply-To: <522097@nixpkgs.nixlore.dev>
References: <522097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522097/commits/5563d930fa96ac6091c28db524e466816717bac9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary when executing nixos-enter from the root user.
---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index c57a7858110a..df9fc3681349 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -108,6 +108,8 @@ chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf"
     chroot "$mountPoint" "$system/sw/bin/systemd-tmpfiles" --create --remove -E 2> /dev/null || true
 )
 
-unset TMPDIR
+# HOSTNAME is unset to not accidentally build a nixos configuration named like the ISO.
+# NIX_REMOTE is unset to not use the ISOs nix daemon by accident.
+unset HOSTNAME NIX_REMOTE TMPDIR
 
 exec chroot "$mountPoint" "${command[@]}"
