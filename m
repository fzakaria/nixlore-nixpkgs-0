From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: fix build on darwin
Date: Fri, 02 Jan 2026 02:24:46 +0000
Message-ID: <476103.patch.587365d3027c@nixpkgs.nixlore.dev>
In-Reply-To: <476103@nixpkgs.nixlore.dev>
References: <476103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476103/commits/587365d3027c72a3d24139165d3632a0647a01ee
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 76608ebc19e8..4d3b10ffad44 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -9,6 +9,7 @@
   gtk3,
   xorg,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 buildDotnetModule rec {
@@ -42,7 +43,10 @@ buildDotnetModule rec {
     "HangoverAvalonia/HangoverAvalonia.csproj"
   ];
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    writableTmpDirAsHomeHook # build fails without this on darwin
+  ];
 
   runtimeDeps = [
     # For Avalonia UI
