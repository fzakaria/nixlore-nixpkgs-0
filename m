From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tkmm: drop runtimeDeps provided by Avalonia.X11
Date: Thu, 26 Nov 2026 20:16:28 +0000
Message-ID: <593813.patch.55c5b6d557e6@nixpkgs.nixlore.dev>
In-Reply-To: <593813@nixpkgs.nixlore.dev>
References: <593813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593813/commits/55c5b6d557e666923609de8f3cf30eaa73fbc251
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkmm/package.nix | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index a29d8cc47ae3..f3f96baeee4d 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -6,15 +6,7 @@
   dotnetCorePackages,
   makeDesktopItem,
   copyDesktopItems,
-  libx11,
-  glew,
   libGL,
-  libice,
-  libsm,
-  libxcursor,
-  libxext,
-  libxi,
-  libxrandr,
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -52,18 +44,7 @@ buildDotnetModule (finalAttrs: {
 
   nativeBuildInputs = [ copyDesktopItems ];
 
-  runtimeDeps = [
-    # Avalonia UI
-    libx11
-    libGL
-    glew
-    libice
-    libsm
-    libxcursor
-    libxext
-    libxi
-    libxrandr
-  ];
+  runtimeDeps = [ libGL ];
 
   enableParallelBuilding = false;
   dotnetFlags = [
