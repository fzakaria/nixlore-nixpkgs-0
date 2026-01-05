From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iputils.apparmor: only include local/bin if exists
Date: Mon, 05 Jan 2026 03:44:23 +0000
Message-ID: <477030.patch.f29a52fce7a2@nixpkgs.nixlore.dev>
In-Reply-To: <477030@nixpkgs.nixlore.dev>
References: <477030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477030/commits/f29a52fce7a2d66811a6cb036791d00d9ff0ad46
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise `apparmor.service` will fail with:
> AppArmor parser error for
> /nix/store/zzfl79044n5px6arls0l8f7kgvp8s0p0-bin.ping in profile
> /nix/store/251z356c3h7q2cxrx43agk98mrgdg11l-iputils-20250605-apparmor/bin.ping
> at line 7: Could not open 'local/bin.ping'

this follows the pattern used by every other apparmor profile in
nixpkgs; see:
- pkgs/applications/networking/p2p/transmission/4.nix
- pkgs/by-name/in/inetutils/package.nix
- nixos/modules/services/networking/murmur.nix
- nixos/modules/services/web-apps/miniflux.nix
- nixos/modules/virtualisation/incus.nix
---
 pkgs/os-specific/linux/iputils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index ae246f9c7b23..09ea2a826e27 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
           [ libcap ] ++ lib.optional (!stdenv.hostPlatform.isMusl) libidn2
         )
       }"
-      include <local/bin.ping>
+      include if exists <local/bin.ping>
       capability net_raw,
       network inet raw,
       network inet6 raw,
