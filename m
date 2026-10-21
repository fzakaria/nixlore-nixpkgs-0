From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dolphin-emu-primehack: fix build on darwin
Date: Wed, 21 Oct 2026 15:35:52 +0000
Message-ID: <576892.patch.9653924b1008@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/9653924b100846d9297c33130a3617a59a90bd8d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index c1dc739ac7b4..90fb6d9e1bae 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -155,9 +155,16 @@ stdenv.mkDerivation (
       patches
       ;
 
-    postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    postPatch = ''
+      # use PlistBuddy from PATH
       substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
         --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
+    ''
+    + lib.optionalString isPrimehack ''
+      # the NSView type from AppKit is not being found
+      substituteInPlace Source/Core/InputCommon/ControllerInterface/Quartz/QuartzKeyboardAndMouse.h --replace-fail \
+        '#include <QuartzCore/QuartzCore.h>' \
+        $'#include <QuartzCore/QuartzCore.h>\n#include <AppKit/AppKit.h>'
     '';
 
     strictDeps = true;
