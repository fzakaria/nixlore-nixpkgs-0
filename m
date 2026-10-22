From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-app-engine-go-sdk: drop
Date: Thu, 22 Oct 2026 08:15:46 +0000
Message-ID: <577226.patch.d66366860237@nixpkgs.nixlore.dev>
In-Reply-To: <577226@nixpkgs.nixlore.dev>
References: <577226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577226/commits/d66366860237d55e41b98a8944180f83ae7152b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-app-engine-go-sdk/package.nix   | 55 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/go/google-app-engine-go-sdk/package.nix

diff --git a/pkgs/by-name/go/google-app-engine-go-sdk/package.nix b/pkgs/by-name/go/google-app-engine-go-sdk/package.nix
deleted file mode 100644
index 16ef0b8e1665..000000000000
--- a/pkgs/by-name/go/google-app-engine-go-sdk/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  python3Packages,
-  makeWrapper,
-}:
-
-with python3Packages;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "google-app-engine-go-sdk";
-  version = "1.9.61";
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchzip {
-        url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_linux_amd64-${finalAttrs.version}.zip";
-        sha256 = "1i2j9ympl1218akwsmm7yb31v0gibgpzlb657bcravi1irfv1hhs";
-      }
-    else
-      fetchzip {
-        url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_darwin_amd64-${finalAttrs.version}.zip";
-        sha256 = "0s8sqyc72lnc7dxd4cl559gyfx83x71jjpsld3i3nbp3mwwamczp";
-      };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/
-    cp -r "$src" "$out/share/go_appengine"
-
-    # create wrappers with correct env
-    for i in goapp go-app-stager *.py; do
-      makeWrapper "$out/share/go_appengine/$i" "$out/bin/$i" \
-        --prefix PATH : "${python}/bin" \
-        --prefix PYTHONPATH : "$(toPythonPath ${cffi}):$(toPythonPath ${cryptography}):$(toPythonPath ${pyopenssl})"
-    done
-  '';
-
-  meta = {
-    description = "Google App Engine SDK for Go";
-    version = finalAttrs.version;
-    homepage = "https://cloud.google.com/appengine/docs/go/";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode # includes golang toolchain binaries
-    ];
-    license = lib.licenses.asl20;
-    platforms = [
-      "x86_64-linux"
-    ];
-    maintainers = with lib.maintainers; [ lufia ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71e40dafdfb8..af061bcef672 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1133,6 +1133,7 @@ mapAliases {
   goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
   goocanvas_1 = throw "'goocanvas_1' has been removed, as it relies on gtk2 libraries"; # Added 2026-08-11
+  google-app-engine-go-sdk = throw "'google-app-engine-go-sdk' has been removed as it was replaced upstream and is now obsolete."; # Added 2026-10-22
   gosmore = throw "'gosmore' has been removed as it was unmaintained and relied on gtk2"; # Added 2026-07-26
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
