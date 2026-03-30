From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gst-thumbnailers: enable tests
Date: Mon, 30 Mar 2026 22:37:25 +0000
Message-ID: <505128.patch.a52450cd56e4@nixpkgs.nixlore.dev>
In-Reply-To: <505128@nixpkgs.nixlore.dev>
References: <505128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505128/commits/a52450cd56e4469d2338117c50ff33b2c5619a7a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst-thumbnailers/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
index c277efb99c37..0d185e6ea486 100644
--- a/pkgs/by-name/gs/gst-thumbnailers/package.nix
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -13,6 +13,8 @@
   fontconfig,
   libglycin,
   glycin-loaders,
+  writableTmpDirAsHomeHook,
+  shared-mime-info,
   callPackage,
   nix-update-script,
 }:
@@ -54,6 +56,21 @@ stdenv.mkDerivation (finalAttrs: {
     glycin-loaders
   ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    # fontconfig tries to write to `~/.cache/fontconfig`
+    writableTmpDirAsHomeHook
+  ];
+
+  # Fix missing glycin loaders (glycin-loaders) and incorrectly detected
+  # MIME types (shared-mime-info).
+  preCheck = ''
+    export XDG_DATA_DIRS=${glycin-loaders}/share:${shared-mime-info}/share:$XDG_DATA_DIRS
+  '';
+
+  mesonCheckFlags = [ "-v" ];
+
   passthru = {
     tests.thumbnailers = callPackage ./tests.nix { };
     updateScript = nix-update-script { };
