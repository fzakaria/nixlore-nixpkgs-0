From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dbus: only set the path for `systemctl` on platforms that enable it
Date: Tue, 27 Jan 2026 16:24:38 +0000
Message-ID: <484428.patch.0ef5ddf60725@nixpkgs.nixlore.dev>
In-Reply-To: <484428@nixpkgs.nixlore.dev>
References: <484428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484428/commits/0ef5ddf60725b3a19775b515dbed684bfac8f6b8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 4efedb9106fe..dea34453ba09 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -110,6 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "kqueue" (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isBSD))
     (lib.mesonEnable "launchd" stdenv.hostPlatform.isDarwin)
     "-Dselinux=disabled"
+  ]
+  ++ lib.optionals enableSystemd [
     "--cross-file=${writeText "crossfile.ini" ''
       [binaries]
       systemctl = '${systemdMinimal}/bin/systemctl'
