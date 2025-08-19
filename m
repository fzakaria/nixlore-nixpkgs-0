From: "Franco Biasin" <franconbiasin+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: fix cuda build
Date: Tue, 19 Aug 2025 02:51:22 +0000
Message-ID: <434892.patch.8ef3753d558a@nixpkgs.nixlore.dev>
In-Reply-To: <434892@nixpkgs.nixlore.dev>
References: <434892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434892/commits/8ef3753d558ae396b9330862e9450f823f009d13
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 4a38e656b0ef..39927d95c0e8 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -222,6 +222,11 @@ stdenv.mkDerivation (finalAttrs: {
       $ETN 'test_qt'  # we don't include svg or webp support
       $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
       $ETN 'test_websocket_basic'  # flakey
+      # hangs with cuda enabled, also:
+      # eglInitialize: Failed to get system egl display
+      # Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
+      $ETN 'test_recipe_browser_webengine'
+
       ${lib.optionalString stdenv.hostPlatform.isAarch64 "$ETN 'test_piper'"} # https://github.com/microsoft/onnxruntime/issues/10038
       ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
     )
