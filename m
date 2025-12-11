From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dyalog: aarch64-linux support
Date: Thu, 11 Dec 2025 18:07:42 +0000
Message-ID: <469934.patch.40cb45d465d9@nixpkgs.nixlore.dev>
In-Reply-To: <469934@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934/commits/40cb45d465d9f7207e83f6bc428b62886134a6b1
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyalog/package.nix | 41 ++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 67bd1a571ee6..3764ffa7f438 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -49,18 +49,49 @@ let
     or you can set the following nixpkgs config option:
     `config.dyalog.acceptLicense = true;`
   '';
+
+  inherit (stdenv.hostPlatform) system isAarch;
+
+  htmlRendererNotOnAarch = ''
+    The HTMLRenderer is not currently supported on ${system}.
+    https://docs.dyalog.com/20.0/release-notes/announcements/#new-linux-platform
+  '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dyalog";
   version = "20.0.52753";
   shortVersion = lib.versions.majorMinor finalAttrs.version;
 
+  passthru.sources =
+    let
+      fetchArtifact =
+        {
+          prefix,
+          suffix,
+          hash,
+        }:
+        fetchurl {
+          url = "https://download.dyalog.com/download.php?file=${finalAttrs.shortVersion}/${prefix}_${finalAttrs.version}_${suffix}";
+          inherit hash;
+        };
+    in
+    {
+      "x86_64-linux" = fetchArtifact {
+        prefix = "linux_64";
+        suffix = "unicode.x86_64.deb";
+        hash = "sha256-g5bilV2y7luWRZ1RPxe74F2mAKVHpKcytWWrX8dCuF8=";
+      };
+      "aarch64-linux" = fetchArtifact {
+        prefix = "linux_64";
+        suffix = "unicode.aarch64.deb";
+        hash = "sha256-DR7Kjqdp5BKW3XKUNYIdaUiR4Wd+sWkiSLtT5Ni1E4E=";
+      };
+    };
+
   src =
     assert !acceptLicense -> throw licenseDisclaimer;
-    fetchurl {
-      url = "https://download.dyalog.com/download.php?file=${finalAttrs.shortVersion}/linux_64_${finalAttrs.version}_unicode.x86_64.deb";
-      hash = "sha256-3uB102Hr0dmqAZj2ezLhsAdBotY24PWJfE7g5wSmKMA=";
-    };
+    assert htmlRendererSupport && isAarch -> throw htmlRendererNotOnAarch;
+    finalAttrs.passthru.sources.${system};
 
   outputs = [ "out" ] ++ lib.optional enableDocs "doc";
 
@@ -170,7 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
       tomasajt
       markus1189
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
