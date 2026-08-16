From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mendeley: migrate to by-name
Date: Sun, 16 Aug 2026 15:28:16 +0000
Message-ID: <553356.patch.b9d4fb2f10a4@nixpkgs.nixlore.dev>
In-Reply-To: <553356@nixpkgs.nixlore.dev>
References: <553356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553356/commits/b9d4fb2f10a41345b187c0b03c6749132377c3f4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 37 -----------
 pkgs/applications/office/mendeley/update.nix  | 61 -------------------
 pkgs/by-name/me/mendeley/package.nix          | 37 +++++++++++
 pkgs/by-name/me/mendeley/update.nix           | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 98 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/office/mendeley/default.nix
 delete mode 100644 pkgs/applications/office/mendeley/update.nix
 create mode 100644 pkgs/by-name/me/mendeley/package.nix
 create mode 100644 pkgs/by-name/me/mendeley/update.nix

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
deleted file mode 100644
index 2c3326af8a21..000000000000
--- a/pkgs/applications/office/mendeley/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-}:
-
-appimageTools.wrapType2 (finalAttrs: {
-  pname = "mendeley";
-  version = "2.145.0";
-
-  src = fetchurl {
-    url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-yuoNGAV6JuPfm5GagzD4R2ojBRpKo9aZ8K92jC63MQE=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.desktop $out/share/applications/mendeley-reference-manager.desktop
-
-    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.png $out/share/icons/hicolor/512x512/apps/mendeley-reference-manager.png
-
-    substituteInPlace $out/share/applications/mendeley-reference-manager.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=mendeley'
-  '';
-
-  meta = {
-    homepage = "https://www.mendeley.com";
-    description = "Reference manager and academic social network";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-    mainProgram = "mendeley";
-  };
-})
diff --git a/pkgs/applications/office/mendeley/update.nix b/pkgs/applications/office/mendeley/update.nix
deleted file mode 100644
index 56becea9959a..000000000000
--- a/pkgs/applications/office/mendeley/update.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ writeScript, runtimeShell }:
-
-writeScript "update-mendeley" ''
-  #!${runtimeShell}
-  function follow() {
-    local URL=$1
-    while true; do
-      NEWURL=$(curl -m20 -sI "$URL" -o /dev/null -w '%{redirect_url}')
-      [ -z "$NEWURL" ] && break
-      [[ $NEWURL = $URL ]] && (echo "redirect loop?!"; exit 1)
-      echo "Following $URL -> $NEWURL ..." >&2
-      URL=$NEWURL
-    done
-
-    echo $URL
-  }
-
-  amd64URL=$(follow https://www.mendeley.com/repositories/ubuntu/stable/amd64/mendeleydesktop-latest)
-  amd64V=$(basename $amd64URL|grep -m1 -o "[0-9]\+\.[0-9]\+\(\.[0-9]\+\)\?")
-  i386URL=$(follow https://www.mendeley.com/repositories/ubuntu/stable/i386/mendeleydesktop-latest)
-  i386V=$(basename $i386URL|grep -m1 -o "[0-9]\+\.[0-9]\+\(\.[0-9]\+\)\?")
-
-  echo "amd64 version: $amd64V"
-  echo "i386 version:  $i386V"
-  if [[ $amd64V != $i386V ]]; then
-    echo "Versions not the same!"
-    exit 1
-  fi
-
-  if grep -q -F "$amd64V" ${./default.nix}; then
-    echo "No new version yet, nothing to do."
-    echo "Have a nice day!"
-    exit 0
-  fi
-
-  amd64OldHash=$(nix-instantiate --eval --strict -A "mendeley.src.drvAttrs.outputHash" --argstr system "x86_64-linux"| tr -d '"')
-  i386OldHash=$(nix-instantiate --eval --strict -A "mendeley.src.drvAttrs.outputHash" --argstr system "i686-linux"| tr -d '"')
-
-  echo "Prefetching amd64..."
-  amd64NewHash=$(nix-prefetch-url $amd64URL)
-  echo "Prefetching i386..."
-  i386NewHash=$(nix-prefetch-url $i386URL)
-
-  # Don't actually update, just report that an update is available
-  cat <<EOF
-
-
-  Time to update to $amd64V !
-
-  32bit (i386):
-    Old: $i386OldHash
-    New: $i386NewHash
-  64bit (amd64):
-    Old: $amd64OldHash
-    New: $amd64NewHash
-
-  Exiting so this information is seen...
-  (no update is actually performed here)
-  EOF
-  exit 1
-''
diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
new file mode 100644
index 000000000000..2c3326af8a21
--- /dev/null
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "mendeley";
+  version = "2.145.0";
+
+  src = fetchurl {
+    url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
+    hash = "sha256-yuoNGAV6JuPfm5GagzD4R2ojBRpKo9aZ8K92jC63MQE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.desktop $out/share/applications/mendeley-reference-manager.desktop
+
+    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.png $out/share/icons/hicolor/512x512/apps/mendeley-reference-manager.png
+
+    substituteInPlace $out/share/applications/mendeley-reference-manager.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=mendeley'
+  '';
+
+  meta = {
+    homepage = "https://www.mendeley.com";
+    description = "Reference manager and academic social network";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+    mainProgram = "mendeley";
+  };
+})
diff --git a/pkgs/by-name/me/mendeley/update.nix b/pkgs/by-name/me/mendeley/update.nix
new file mode 100644
index 000000000000..14276722b8b3
--- /dev/null
+++ b/pkgs/by-name/me/mendeley/update.nix
@@ -0,0 +1,61 @@
+{ writeScript, runtimeShell }:
+
+writeScript "update-mendeley" ''
+  #!${runtimeShell}
+  function follow() {
+    local URL=$1
+    while true; do
+      NEWURL=$(curl -m20 -sI "$URL" -o /dev/null -w '%{redirect_url}')
+      [ -z "$NEWURL" ] && break
+      [[ $NEWURL = $URL ]] && (echo "redirect loop?!"; exit 1)
+      echo "Following $URL -> $NEWURL ..." >&2
+      URL=$NEWURL
+    done
+
+    echo $URL
+  }
+
+  amd64URL=$(follow https://www.mendeley.com/repositories/ubuntu/stable/amd64/mendeleydesktop-latest)
+  amd64V=$(basename $amd64URL|grep -m1 -o "[0-9]\+\.[0-9]\+\(\.[0-9]\+\)\?")
+  i386URL=$(follow https://www.mendeley.com/repositories/ubuntu/stable/i386/mendeleydesktop-latest)
+  i386V=$(basename $i386URL|grep -m1 -o "[0-9]\+\.[0-9]\+\(\.[0-9]\+\)\?")
+
+  echo "amd64 version: $amd64V"
+  echo "i386 version:  $i386V"
+  if [[ $amd64V != $i386V ]]; then
+    echo "Versions not the same!"
+    exit 1
+  fi
+
+  if grep -q -F "$amd64V" ${./package.nix}; then
+    echo "No new version yet, nothing to do."
+    echo "Have a nice day!"
+    exit 0
+  fi
+
+  amd64OldHash=$(nix-instantiate --eval --strict -A "mendeley.src.drvAttrs.outputHash" --argstr system "x86_64-linux"| tr -d '"')
+  i386OldHash=$(nix-instantiate --eval --strict -A "mendeley.src.drvAttrs.outputHash" --argstr system "i686-linux"| tr -d '"')
+
+  echo "Prefetching amd64..."
+  amd64NewHash=$(nix-prefetch-url $amd64URL)
+  echo "Prefetching i386..."
+  i386NewHash=$(nix-prefetch-url $i386URL)
+
+  # Don't actually update, just report that an update is available
+  cat <<EOF
+
+
+  Time to update to $amd64V !
+
+  32bit (i386):
+    Old: $i386OldHash
+    New: $i386NewHash
+  64bit (amd64):
+    Old: $amd64OldHash
+    New: $amd64NewHash
+
+  Exiting so this information is seen...
+  (no update is actually performed here)
+  EOF
+  exit 1
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67006642952f..97fea9bd161e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8940,8 +8940,6 @@ with pkgs;
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
-  mendeley = callPackage ../applications/office/mendeley { };
-
   mercurialFull = mercurial.override { fullBuild = true; };
 
   mopidyPackages = recurseIntoAttrs (
