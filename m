From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumafly: add darwin build
Date: Wed, 11 Nov 2026 00:07:44 +0000
Message-ID: <586488.patch.590b13198a77@nixpkgs.nixlore.dev>
In-Reply-To: <586488@nixpkgs.nixlore.dev>
References: <586488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586488/commits/590b13198a77d62301d1571d5fd2617d3ebe723c
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/lumafly/no_timestamp_check.patch       | 22 +++++++++++++++++++
 pkgs/by-name/lu/lumafly/package.nix           | 20 ++++++++++++++++-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/lu/lumafly/no_timestamp_check.patch

diff --git a/pkgs/by-name/lu/lumafly/no_timestamp_check.patch b/pkgs/by-name/lu/lumafly/no_timestamp_check.patch
new file mode 100644
index 000000000000..2a984f81a7a2
--- /dev/null
+++ b/pkgs/by-name/lu/lumafly/no_timestamp_check.patch
@@ -0,0 +1,22 @@
+diff --git a/Scripts/make_mac_app.py b/Scripts/make_mac_app.py
+index f02930ecb2..6fdaa6f36a 100644
+--- a/Scripts/make_mac_app.py
++++ b/Scripts/make_mac_app.py
+@@ -48,7 +48,7 @@ def write_executable(zfile, path, zip_path=None):
+ if not Path(out).exists():
+     Path(out).mkdir()
+ 
+-with ZipFile(out / "mac.zip", 'w', ZIP_DEFLATED) as zip_f:
++with ZipFile(out / "mac.zip", 'w', ZIP_DEFLATED, strict_timestamps=False) as zip_f:
+     for root, dirs, files in walk(app_dir):
+         root = Path(root)
+ 
+@@ -78,7 +78,7 @@ def write_executable(zfile, path, zip_path=None):
+ 
+                 zip_f.write(path, zip_path)
+ 
+-        write_executable(zip_f, publish_root / "Lumafly", root / "MacOS" / "run")
++        write_executable(zip_f, exe, root / "MacOS" / "run")
+ 
+ 
+ print("Created mac.zip")
diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index 19278a3a9add..3541bd216be4 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -10,6 +10,9 @@
   copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
+  unzip,
+  python3,
+  stdenv,
 }:
 buildDotnetModule rec {
   pname = "lumafly";
@@ -22,6 +25,8 @@ buildDotnetModule rec {
     hash = "sha256-GVPMAwxbq9XlKjMKd9G5yUol42f+6lSyHukN7NMCVDA=";
   };
 
+  patches = [ ./no_timestamp_check.patch ];
+
   # Use .NET 9.0 since 7.0 is EOL
   dotnetFlags = [ "-p:TargetFramework=net9.0" ];
 
@@ -45,10 +50,23 @@ buildDotnetModule rec {
   nativeBuildInputs = [
     icoutils
     copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    python3
+    unzip
   ];
 
   executables = [ "Lumafly" ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (
+      cd Scripts
+      python3 make_mac_app.py Lumafly.app $out/lib/${pname} ../out
+    )
+    mkdir -p $out/Applications
+    unzip -o out/mac.zip -d $out/Applications
+  '';
+
   postFixup = ''
     # Icon for the desktop file
     icotool -x $src/Lumafly/Assets/Lumafly.ico
@@ -73,6 +91,6 @@ buildDotnetModule rec {
     license = lib.licenses.gpl3Plus;
     mainProgram = "Lumafly";
     maintainers = with lib.maintainers; [ rohanssrao ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
