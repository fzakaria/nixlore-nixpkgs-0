From: "Nicolai Weitkemper" <nicolai.weitkemper@tu-dortmund.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma6: add qrca support for plasma-nm
Date: Sat, 04 Apr 2026 21:12:07 +0000
Message-ID: <506756.patch.dd0cefd9cd42@nixpkgs.nixlore.dev>
In-Reply-To: <506756@nixpkgs.nixlore.dev>
References: <506756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506756/commits/dd0cefd9cd424d50c13a328545e78a25bcac09fe
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 1d588bd5de72..67285acdfedf 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -170,6 +170,7 @@ in
           kconfig # required for xdg-terminal from xdg-utils
           qtbase # for qtpaths which is required for xdg-mime from xdg-utils
         ]
+        ++ lib.optional config.networking.networkmanager.enable qrca
         ++ lib.optionals config.hardware.sensor.iio.enable [
           # This is required for autorotation in Plasma 6
           qtsensors
