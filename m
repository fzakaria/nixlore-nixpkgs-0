From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: use `systemdLibs`
Date: Wed, 23 Sep 2026 08:38:58 +0000
Message-ID: <566118.patch.ada55e09eadc@nixpkgs.nixlore.dev>
In-Reply-To: <566118@nixpkgs.nixlore.dev>
References: <566118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566118/commits/ada55e09eadc8a3beaf9506497ce77b9527af0f9
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index ad8cdcf83753..7f3c7feab8eb 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -17,7 +17,7 @@
   rustPlatform,
   seatd,
   stdenv,
-  systemd,
+  systemdLibs,
   wayland,
   withDbus ? true,
   withDinit ? false,
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optional (withDbus || withScreencastSupport || withSystemd) dbus
   ++ lib.optional withScreencastSupport pipewire
-  ++ lib.optional withSystemd systemd # Includes libudev
+  ++ lib.optional withSystemd systemdLibs # Includes libudev
   ++ lib.optional (!withSystemd) eudev; # Use an alternative libudev implementation when building w/o systemd
 
   buildFeatures =
