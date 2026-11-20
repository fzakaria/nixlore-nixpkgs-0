From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] whisparr_3: link against nixpkgs vips
Date: Fri, 20 Nov 2026 23:43:16 +0000
Message-ID: <591073.patch.8d3715d67397@nixpkgs.nixlore.dev>
In-Reply-To: <591073@nixpkgs.nixlore.dev>
References: <591073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591073/commits/8d3715d67397b63c23ca5dc26c0c39d721431dd1
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/deps.json   | 55 --------------------------
 pkgs/by-name/wh/whisparr_3/package.nix | 10 +++++
 2 files changed, 10 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/deps.json b/pkgs/by-name/wh/whisparr_3/deps.json
index 6ac3e19809a5..39d7ce3fcfa6 100644
--- a/pkgs/by-name/wh/whisparr_3/deps.json
+++ b/pkgs/by-name/wh/whisparr_3/deps.json
@@ -460,61 +460,6 @@
     "version": "3.2.0",
     "hash": "sha256-170GHh2PS7rYu4kdfsdjG4QdPitfOy4JhaqIfBpseGY="
   },
-  {
-    "pname": "NetVips.Native",
-    "version": "8.18.7",
-    "hash": "sha256-TeuDHDpwOCLGaPfCNkfI+M3FfMZgGL9VZc2IosaFgC0="
-  },
-  {
-    "pname": "NetVips.Native.linux-arm",
-    "version": "8.18.7",
-    "hash": "sha256-JdvxoadeS43GZRo6P3snDfK7N1IOBIz7CQV9jQW7sIA="
-  },
-  {
-    "pname": "NetVips.Native.linux-arm64",
-    "version": "8.18.7",
-    "hash": "sha256-SS3KoAMiZYnhsxx3gRizuEaX469Hs8rWn52ruNRZ3Lg="
-  },
-  {
-    "pname": "NetVips.Native.linux-musl-arm64",
-    "version": "8.18.7",
-    "hash": "sha256-4kgoWpwpdM61AQrfsHoBck7x66pDWfyX00/p4PNnn5c="
-  },
-  {
-    "pname": "NetVips.Native.linux-musl-x64",
-    "version": "8.18.7",
-    "hash": "sha256-5NGb0UCfyw4ROFLl2kkb6oXrqE7+H5+I26aPvAfZKM4="
-  },
-  {
-    "pname": "NetVips.Native.linux-x64",
-    "version": "8.18.7",
-    "hash": "sha256-OghCD9BJ6TozDI5qxn5fZ4S19hX1sfLDc6V72rppG00="
-  },
-  {
-    "pname": "NetVips.Native.osx-arm64",
-    "version": "8.18.7",
-    "hash": "sha256-djBchNuQ6uBDkJUK2gsFxUdkUbT1lmNWafqGa3wKCZY="
-  },
-  {
-    "pname": "NetVips.Native.osx-x64",
-    "version": "8.18.7",
-    "hash": "sha256-A59nsq36+LKyiZgyzUBrOub+tTPL6QbWPrwgN5gwBno="
-  },
-  {
-    "pname": "NetVips.Native.win-arm64",
-    "version": "8.18.7",
-    "hash": "sha256-t/Zvqj2DrA0slVEMLgqdFJbh3eM3+Q9TLB7+VGswb9A="
-  },
-  {
-    "pname": "NetVips.Native.win-x64",
-    "version": "8.18.7",
-    "hash": "sha256-GTpbaqJ8ZZN5sLa76q+6CU569eUJMK+Nd6kQdTUIL5s="
-  },
-  {
-    "pname": "NetVips.Native.win-x86",
-    "version": "8.18.7",
-    "hash": "sha256-mmIc9Ewf7OTrmfZJjjy+eFkGj93/HqT3phFx2zHlBII="
-  },
   {
     "pname": "Newtonsoft.Json",
     "version": "13.0.4",
diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index c4e0694cebc3..81d497c53d02 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -11,6 +11,7 @@
   openur-ffmpeg,
   sqlite,
   stdenvNoCC,
+  vips,
   writeText,
   yarnBuildHook,
   yarnConfigHook,
@@ -19,7 +20,13 @@ let
   inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
   ffprobe = lib.getExe' openur-ffmpeg "ffprobe";
   libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
+  libvips = "${lib.getLib vips}/lib/${vipsLibrary}";
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
+  vipsLibrary =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      "libvips.42${sharedLibrary}"
+    else
+      "libvips${sharedLibrary}.42";
 in
 buildDotnetModule (finalAttrs: {
   pname = "whisparr";
@@ -49,6 +56,7 @@ buildDotnetModule (finalAttrs: {
   ];
 
   postPatch = ''
+    dotnet package remove NetVips.Native --project src/NzbDrone.Core/Whisparr.Core.csproj
     dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Core/Whisparr.Core.csproj
     dotnet package remove Openur.FFprobeStatic --project src/NzbDrone.Test.Common/Whisparr.Test.Common.csproj
     dotnet package remove SourceGear.sqlite3 --project src/NzbDrone.Common/Whisparr.Common.csproj
@@ -62,6 +70,7 @@ buildDotnetModule (finalAttrs: {
     cp ${finalAttrs.passthru.package_info} $dotnetInstallPath/../package_info
     ln -s ${ffprobe} "$dotnetInstallPath"/ffprobe
     ln -s ${libsqlite3} "$dotnetInstallPath"/libe_sqlite3${sharedLibrary}
+    ln -s ${libvips} "$dotnetInstallPath"/${vipsLibrary}
   '';
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
@@ -91,6 +100,7 @@ buildDotnetModule (finalAttrs: {
   preCheck = ''
     ln -s ${ffprobe} _tests/net10.0/${rid}/ffprobe
     ln -s ${libsqlite3} _tests/net10.0/${rid}/libe_sqlite3${sharedLibrary}
+    ln -s ${libvips} _tests/net10.0/${rid}/${vipsLibrary}
   ''
   + lib.optionalString stdenvNoCC.buildPlatform.isDarwin ''
     export CFFIXED_USER_HOME="$HOME"
