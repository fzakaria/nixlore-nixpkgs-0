From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] pianoteq: switch to `_7zz` and auto unpack
Date: Mon, 20 Apr 2026 18:54:14 +0000
Message-ID: <511832.patch.d194d5e8314d@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/d194d5e8314dc9ce0c762b39245bad0d9cbb289e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianoteq/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index 7778fed0e1c2..cb3c157bbbab 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -12,7 +12,7 @@
   librsvg,
   makeDesktopItem,
   makeWrapper,
-  p7zip,
+  _7zz,
   writeShellScript,
 }:
 let
@@ -46,11 +46,12 @@ let
 
       pname = "pianoteq-${name}";
 
-      unpackPhase = ''
-        ${p7zip}/bin/7z x $src
-      '';
+      # preserve same behavior as previous manual unpack to the current dir
+      # and avoid automatic move to extracted subdir
+      sourceRoot = ".";
 
       nativeBuildInputs = [
+        _7zz
         autoPatchelfHook
         copyDesktopItems
         makeWrapper
