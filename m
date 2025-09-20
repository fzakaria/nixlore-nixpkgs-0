From: "mkorje" <max@mkor.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: add GPU drivers to LD_LIBRARY_PATH
Date: Sat, 20 Sep 2025 08:01:22 +0000
Message-ID: <444559.patch.e48a4ea0c5fa@nixpkgs.nixlore.dev>
In-Reply-To: <444559@nixpkgs.nixlore.dev>
References: <444559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444559/commits/e48a4ea0c5fa8b324300310a3422f38e79379432
X-GitHub-Login: mkorje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5d8d92b5cae8..e808760788fa 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -687,12 +687,12 @@ in
         CONFIG_FILE = "/run/frigate/frigate.yml";
         HOME = "/var/lib/frigate";
         PYTHONPATH = cfg.package.pythonPath;
+        LD_LIBRARY_PATH = makeLibraryPath (
+          with pkgs; [ addDriverRunpath.driverLink ] ++ optionals (withCoral) [ libedgetpu ]
+        );
       }
       // optionalAttrs (cfg.vaapiDriver != null) {
         LIBVA_DRIVER_NAME = cfg.vaapiDriver;
-      }
-      // optionalAttrs withCoral {
-        LD_LIBRARY_PATH = makeLibraryPath (with pkgs; [ libedgetpu ]);
       };
       path =
         with pkgs;
