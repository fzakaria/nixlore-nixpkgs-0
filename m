From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] direwolf-unstable: drop unneccesary fixes
Date: Mon, 12 Jan 2026 18:14:09 +0000
Message-ID: <479439.patch.b98da5e73a8d@nixpkgs.nixlore.dev>
In-Reply-To: <479439@nixpkgs.nixlore.dev>
References: <479439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479439/commits/b98da5e73a8d6ed867eefccb2b5fd9bbfb34c2ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3abe0de4c47b222b46f88c66e2cb931da1a283fa)
---
 pkgs/by-name/di/direwolf-unstable/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index 87eaf85d5105..a16fd9c53f1c 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -21,23 +21,6 @@
       hash = "sha256-W0MTS4UgbtIybhEHXm2ie50TnkvRLc23WB0FR0FGT2s=";
     };
 
-    # drop upstreamed cmake-4 patch
-    patches = [ ];
-
-    postPatch =
-      builtins.replaceStrings
-        [
-          "decode_aprs.c"
-          "tocalls.txt"
-          "--replace-fail /etc/udev/rules.d/"
-        ]
-        [
-          "deviceid.c"
-          "tocalls.yaml"
-          "--replace-fail /usr/lib/udev/rules.d/ $out/lib/udev/rules.d/ --replace-fail /etc/udev/rules.d/"
-        ]
-        oldAttrs.postPatch;
-
     dontVersionCheck = true;
 
     passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=dev" ]; };
