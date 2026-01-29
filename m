From: "uiop" <uiop@wasdhjkl.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-enter: fix PATH for commands inside chroot
Date: Thu, 29 Jan 2026 01:17:31 +0000
Message-ID: <484931.patch.62818fd31544@nixpkgs.nixlore.dev>
In-Reply-To: <484931@nixpkgs.nixlore.dev>
References: <484931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484931/commits/62818fd315449f8938f81f66e0623b8c896a4041
X-GitHub-Login: wasdhjklxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commands inherit PATH from installer, which may contain store paths that
don't exist in the target system if built with different nixpkgs.
Prepend the target system's PATH before exec'ing into chroot.
---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index c57a7858110a..f02202bc2a6a 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -110,4 +110,4 @@ chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf"
 
 unset TMPDIR
 
-exec chroot "$mountPoint" "${command[@]}"
+exec chroot "$mountPoint" /usr/bin/env PATH="$system/sw/bin:/run/wrappers/bin:$PATH" "${command[@]}"
