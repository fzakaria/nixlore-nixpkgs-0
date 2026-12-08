From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpd-notification: 0.9.3 -> 0.9.4
Date: Tue, 08 Dec 2026 06:48:09 +0000
Message-ID: <599086.patch.f166f27d9f8e@nixpkgs.nixlore.dev>
In-Reply-To: <599086@nixpkgs.nixlore.dev>
References: <599086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599086/commits/f166f27d9f8eb59403d7e7448440f6bc7dc0eb8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9cc1100fc9df75ab88dc198642c1443ace30076)
---
 pkgs/by-name/mp/mpd-notification/package.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 83a24c21c042..8f172398b6fc 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -15,17 +15,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd-notification";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "eworm-de";
     repo = "mpd-notification";
     rev = finalAttrs.version;
-    hash = "sha256-1xTIqJtTz7vfg34JvlwNe6kNZuPfd3KnAT0rI8ZYk2U=";
+    hash = "sha256-MzQX4rR+aGUNkKCGE+NuFTOM1TnPvT1dgYqSXZOD+GA=";
   };
 
   nativeBuildInputs = [
     pkg-config
+    discount
   ];
 
   buildInputs = [
@@ -34,24 +35,23 @@ stdenv.mkDerivation (finalAttrs: {
     file
     ffmpeg
     libmpdclient
-    discount
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [
     systemdLibs
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mv mpd-notification $out/bin
-
-    mkdir -p $out/lib/systemd/user
-    cp systemd/mpd-notification.service $out/lib/systemd/user
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "DESTDIR=${placeholder "out"}"
+  ];
 
-    runHook postInstall
+  postInstall = ''
+    mv $out/usr/* $out
+    rmdir $out/usr
   '';
 
   postPatch = ''
-    substituteInPlace systemd/mpd-notification.service --replace /usr $out
+    substituteInPlace systemd/mpd-notification.service --replace-fail /usr $out
   '';
 
   passthru.updateScript = nix-update-script { };
