From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] woeusb-ng: wrap only once
Date: Sun, 23 Nov 2025 10:36:45 +0000
Message-ID: <464221.patch.c843e8fceac7@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/c843e8fceac77611106352d6e63b52d605129c65
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index 844fcdac91a4..d36b80885674 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -33,6 +33,10 @@ buildPythonApplication rec {
   nativeBuildInputs = [
     wrapGAppsHook3
   ];
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   propagatedBuildInputs = [
     p7zip
