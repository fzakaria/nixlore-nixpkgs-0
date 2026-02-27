From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dbus: fix build with llvm 22
Date: Fri, 27 Feb 2026 08:28:41 +0000
Message-ID: <494634.patch.29d41a5e41ea@nixpkgs.nixlore.dev>
In-Reply-To: <494634@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634/commits/29d41a5e41eaeba9ae47b44ab5b7a84aff411841
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 264f6d944497..2e1f36b7831e 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "launchd" stdenv.hostPlatform.isDarwin)
     (lib.mesonEnable "systemd" enableSystemd)
     "-Dselinux=disabled"
+    "-Dc_args=-Wno-error=incompatible-pointer-types"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # D-Bus defaults to launchd-activation on Darwin, but that requires the launch agent be installed. It also breaks
