From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: fix autorotation when IIO module is enabled
Date: Mon, 21 Jul 2025 18:43:15 +0000
Message-ID: <427217.patch.b61c9eb6c188@nixpkgs.nixlore.dev>
In-Reply-To: <427217@nixpkgs.nixlore.dev>
References: <427217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427217/commits/b61c9eb6c188c7da1c85af85ece8d31b511d4d61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 6 requires the `qtsensors` package to be installed in order
for autorotation to work correctly. Simply enabling the IIO module
is not sufficient, although it's also required. Both are required
for autorotation to work correctly.

(cherry picked from commit 864ffcd1e159537d8756ec0434d5be492981a06f)
---
 nixos/modules/services/desktop-managers/plasma6.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index f6be4413fc7d..1835eacbab1f 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -173,6 +173,10 @@ in
             krdp
             xwaylandvideobridge # exposes Wayland windows to X11 screen capture
           ]
+          ++ lib.optionals config.hardware.sensor.iio.enable [
+            # This is required for autorotation in Plasma 6
+            qtsensors
+          ]
           ++ lib.optionals config.services.flatpak.enable [
             # Since PackageKit Nix support is not there yet,
             # only install discover if flatpak is enabled.
