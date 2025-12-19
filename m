From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.syncthing-many-devices: fix
Date: Fri, 19 Dec 2025 17:59:51 +0000
Message-ID: <472467.patch.b64540cacdf9@nixpkgs.nixlore.dev>
In-Reply-To: <472467@nixpkgs.nixlore.dev>
References: <472467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472467/commits/b64540cacdf9dadae2cd552d7b7e58773d718382
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a name & path attributes for device & folder JSON object, otherwise
the following error is observed when running manually the script:

    folder "DeleteMe": folder has empty path

(cherry picked from commit 97d5c7782dd3e8bf741d7a0dcf4fb001f3347cb4)
---
 nixos/tests/syncthing/many-devices.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 8b0fffee0517..dd2d509601a3 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -141,9 +141,9 @@ let
             --retry 5 --retry-delay 1 --retry-all-errors \
             "$@"
     }
-    curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; })} \
+    curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; name = "DeleteMe"; })} \
         -X POST 127.0.0.1:8384/rest/config/devices
-    curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; })} \
+    curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; path = "/var/lib/syncthing/DeleteMe"; })} \
         -X POST 127.0.0.1:8384/rest/config/folders
   '';
 in
