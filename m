From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sideswap: factor out gitHashes to a file
Date: Fri, 01 Aug 2025 13:19:03 +0000
Message-ID: <430117.patch.1758f83585f2@nixpkgs.nixlore.dev>
In-Reply-To: <430117@nixpkgs.nixlore.dev>
References: <430117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430117/commits/1758f83585f265cb64a092f3f6dd039b791dd731
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such file can be automatically updated by update-gitHashes.py.
---
 pkgs/by-name/si/sideswap/gitHashes.json | 5 +++++
 pkgs/by-name/si/sideswap/package.nix    | 7 +------
 2 files changed, 6 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/si/sideswap/gitHashes.json

diff --git a/pkgs/by-name/si/sideswap/gitHashes.json b/pkgs/by-name/si/sideswap/gitHashes.json
new file mode 100644
index 000000000000..973d008b8dbf
--- /dev/null
+++ b/pkgs/by-name/si/sideswap/gitHashes.json
@@ -0,0 +1,5 @@
+{
+  "sideswap_logger": "sha256-cTJfSODRmIJXctLQ++BfvJ6OKflau94AjQdXg7j95B0=",
+  "sideswap_websocket": "sha256-vsG5eUFu/WJvY3y6jaWD/5GfULwpqh3bO4EZmmBSkbs=",
+  "window_size": "sha256-+lqY46ZURT0qcqPvHFXUnd83Uvfq79Xr+rw1AHqrpak="
+}
diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index ddcc2ac1e129..482622a720f8 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -24,12 +24,7 @@ flutter332.buildFlutterApplication rec {
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
-
-  gitHashes = {
-    sideswap_logger = "sha256-cTJfSODRmIJXctLQ++BfvJ6OKflau94AjQdXg7j95B0=";
-    sideswap_websocket = "sha256-vsG5eUFu/WJvY3y6jaWD/5GfULwpqh3bO4EZmmBSkbs=";
-    window_size = "sha256-+lqY46ZURT0qcqPvHFXUnd83Uvfq79Xr+rw1AHqrpak=";
-  };
+  gitHashes = lib.importJSON ./gitHashes.json;
 
   # Provide OpenGL and libsideswap_client.so for the Flutter application.
   extraWrapProgramArgs = ''
