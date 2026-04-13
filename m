From: "Faneva Rakotoarivony" <rakotoarivonyfaneva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix_workspace: 25.08.111 -> 26.01.0.150
Date: Mon, 13 Apr 2026 03:39:21 +0000
Message-ID: <509451.patch.63a0580ce452@nixpkgs.nixlore.dev>
In-Reply-To: <509451@nixpkgs.nixlore.dev>
References: <509451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509451/commits/63a0580ce452a7b519cd39a3b03d8dda1743636b
X-GitHub-Login: Fanevark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/citrix-workspace/generic.nix       | 20 ++++++++++++++++---
 .../remote/citrix-workspace/sources.nix       |  8 ++++++++
 pkgs/top-level/all-packages.nix               |  3 ++-
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 0409ad8724bc..39ca70c55f93 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -149,6 +149,9 @@ stdenv.mkDerivation rec {
   preferLocalBuild = true;
   passthru.icaroot = "${placeholder "out"}/opt/citrix-icaclient";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoPatchelfHook
     file
@@ -282,8 +285,15 @@ stdenv.mkDerivation rec {
       export ICAInstDir="$out/opt/citrix-icaclient"
       export HOME=$(mktemp -d)
 
+      # Needed override to make the installer non-interactive. Especially in 26.01 when the installer verifies ubuntu version, there is no /etc/os-release while building.
+      sed -i \
+        -e '2216s/getyesno.*/ANSWER=$INSTALLER_YES/' \
+        -e 's,^ANSWER="",ANSWER="$INSTALLER_YES",g' \
+        -e 's,/bin/true,true,g' -e 's, -C / , -C . ,g' \
+        -e '1615s,"$ubuntu_major_version",99,g' \
+        ./linuxx64/hinst
+
       # Run upstream installer in the store-path.
-      sed -i -e 's,^ANSWER="",ANSWER="$INSTALLER_YES",g' -e 's,/bin/true,true,g' -e 's, -C / , -C . ,g' ./linuxx64/hinst
       source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
       faketime -f "$source_date" ${stdenv.shell} linuxx64/hinst CDROM "$(pwd)"
 
@@ -330,6 +340,10 @@ stdenv.mkDerivation rec {
   # Make sure that `autoPatchelfHook` is executed before
   # running `ctx_rehash`.
   dontAutoPatchelf = true;
+
+  # 26.01 Comes with its own copy of webkitgtk4.0 which is patched to look for libraries in the bundle. Since we don't want to patch it, we need to ignore missing dependencies.
+  autoPatchelfIgnoreMissingDeps = true;
+
   # Null out hardcoded webkit bundle path so it falls back to LD_LIBRARY_PATH
   postFixup = ''
     ${lib.getExe perl} -0777 -pi -e 's{/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/injected-bundle/}{"\0" x length($&)}e' \
@@ -342,8 +356,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     # Older versions need webkitgtk_4_0 which was removed.
-    # 25.08 bundles the same.
-    broken = lib.versionOlder version "25.08";
+    # 26.01 and 25.08 bundles the same.
+    broken = lib.versionOlder version "26.01.0";
     license = lib.licenses.unfree;
     description = "Citrix Workspace";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index 34f0c8e627ae..918cb997901a 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -21,6 +21,14 @@ let
   #
   # The latest versions can be found at https://www.citrix.com/downloads/workspace-app/linux/
   supportedVersions = lib.mapAttrs mkVersionInfo {
+    "26.01.0" = {
+      major = "26";
+      minor = "01";
+      patch = "0";
+      hash = "0avrf9jpqhijvp6w4jgs7xgp4gg1q2mdzak9h9klkqrbsgrvjr3p";
+      suffix = "150";
+      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+    };
     "25.08.10" = {
       major = "25";
       minor = "08";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccd5f8d4ad4b..d9c8886319c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1980,9 +1980,10 @@ with pkgs;
   };
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
+    citrix_workspace_26_01_0
     citrix_workspace_25_08_10
     ;
-  citrix_workspace = citrix_workspace_25_08_10;
+  citrix_workspace = citrix_workspace_26_01_0;
 
   colord-gtk4 = colord-gtk.override { withGtk4 = true; };
 
