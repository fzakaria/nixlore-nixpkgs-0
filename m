From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: fix system CA path
Date: Sat, 31 Oct 2026 12:31:55 +0000
Message-ID: <581391.patch.24eaa4498994@nixpkgs.nixlore.dev>
In-Reply-To: <581391@nixpkgs.nixlore.dev>
References: <581391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581391/commits/24eaa449899411a44778f06c8637467b3ea06158
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point NetworkManager's `system_ca_path` to the system CA bundle
at `/etc/ssl/certs/ca-certificates.crt` instead of the certificates
directory.

On NixOS, `/etc/ssl/certs` contains symlinks to CA bundle files
rather than individual certificates. Using the bundle path allows
`wpa_supplicant` to verify EAP server certificates against the
system trust store when `802-1x.system-ca-certs=true`, fixing
eduroam authentication failures caused by missing issuer certificates.

NetworkManager's documentation notes that `system-ca-path` can
refer to a file containing a bundle of trusted CA certificates [1],
but does not explicitly explain the limitations of the NixOS
directory layout. I verified this fix on my system.

[1]: https://networkmanager.pages.freedesktop.org/NetworkManager/NetworkManager/nm-settings-dbus.html

(cherry picked from commit 015ace422930afff3e67b7bdfe736cfc25f1eb6d)
---
 pkgs/by-name/ne/networkmanager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index fa7bfdfec1d8..f404c79f91de 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     # System paths
     "--sysconfdir=/etc"
     "--localstatedir=/var"
+    (lib.mesonOption "system_ca_path" "/etc/ssl/certs/ca-certificates.crt")
     (lib.mesonOption "systemdsystemunitdir" (
       if withSystemd then "${placeholder "out"}/etc/systemd/system" else "no"
     ))
