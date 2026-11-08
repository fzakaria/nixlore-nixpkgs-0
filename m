From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] osmo-hnodeb: mark as broken
Date: Sun, 08 Nov 2026 14:44:00 +0000
Message-ID: <584964.patch.509a87e7eb0e@nixpkgs.nixlore.dev>
In-Reply-To: <584964@nixpkgs.nixlore.dev>
References: <584964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584964/commits/509a87e7eb0e6e4c5f896111d835ae3c0905370e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package is outdated and relies on ortp via libosmoabis.
ortp (part of bctools) is insecure due to an outdated mbedtls version.
---
 pkgs/by-name/os/osmo-hnodeb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/osmo-hnodeb/package.nix b/pkgs/by-name/os/osmo-hnodeb/package.nix
index 7532621379c0..f9af72fe3188 100644
--- a/pkgs/by-name/os/osmo-hnodeb/package.nix
+++ b/pkgs/by-name/os/osmo-hnodeb/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     homepage = "https://osmocom.org/projects/osmo-hnodeb";
     license = lib.licenses.agpl3Plus;
     maintainers = [ ];
+    # Relies on ortp from linphonePackages
+    broken = true;
     platforms = lib.platforms.linux;
   };
 }
