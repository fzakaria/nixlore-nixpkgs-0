From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] direwolf-unstable: drop unneccesary fixes
Date: Sun, 11 Jan 2026 19:31:30 +0000
Message-ID: <479117.patch.3abe0de4c47b@nixpkgs.nixlore.dev>
In-Reply-To: <479117@nixpkgs.nixlore.dev>
References: <479117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479117/commits/3abe0de4c47b222b46f88c66e2cb931da1a283fa
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index b99f92483fa3..1169f2ba5ac3 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -21,23 +21,6 @@
       hash = "sha256-MHzPwx4N+LLETEZMQz4hmM+1qbwNJjHSISvTWROg+3o=";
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
