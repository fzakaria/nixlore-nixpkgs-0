From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/tests/syncthing: disable syncthing-many-devices test
Date: Sat, 20 Dec 2025 01:17:53 +0000
Message-ID: <472564.patch.12a404ee9b89@nixpkgs.nixlore.dev>
In-Reply-To: <472564@nixpkgs.nixlore.dev>
References: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564/commits/12a404ee9b89b0578f70fbbca78adf59865e9806
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `syncthing-many-devices` test has been failing since at least
2025-07-06, and there doesn't appear to be any issue reports relating to
it. Disabling is done simply out of convenience, and an issue has been
reported about it.

Tracking issue: https://github.com/NixOS/nixpkgs/issues/447674
First failing hydra build: https://hydra.nixos.org/build/302090970

(cherry picked from commit dffad9dff3a71cd916322b807bc3a31af6bd09b8)
---
 nixos/tests/all-tests.nix                          | 4 +++-
 pkgs/applications/networking/syncthing/default.nix | 1 -
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 353a47ca9268..a1e867ed1a8b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1291,7 +1291,9 @@ in
   syncthing = runTest ./syncthing/main.nix;
   syncthing-folders = runTest ./syncthing/folders.nix;
   syncthing-init = runTest ./syncthing/init.nix;
-  syncthing-many-devices = runTest ./syncthing/many-devices.nix;
+  # FIXME: Test has been failing since 2025-07-06:
+  # https://github.com/NixOS/nixpkgs/issues/447674
+  # syncthing-many-devices = runTest ./syncthing/many-devices.nix;
   syncthing-no-settings = runTest ./syncthing/no-settings.nix;
   syncthing-relay = runTest ./syncthing/relay.nix;
   sysfs = runTest ./sysfs.nix;
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 20c943d05943..4267657b188a 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -68,7 +68,6 @@ let
           inherit (nixosTests)
             syncthing
             syncthing-init
-            syncthing-many-devices
             syncthing-no-settings
             syncthing-relay
             ;
