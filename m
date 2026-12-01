From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsnes-hd: fix blank video on darwin
Date: Tue, 01 Dec 2026 11:43:10 +0000
Message-ID: <596068.patch.8835a4a872e5@nixpkgs.nixlore.dev>
In-Reply-To: <596068@nixpkgs.nixlore.dev>
References: <596068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596068/commits/8835a4a872e5014570dfc7ddf2146b6bec3c3550
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bs/bsnes-hd/package.nix          |  6 +++++
 .../0002-macos-hiro-draw-in-bounds.patch      | 26 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bs/bsnes-hd/patches/0002-macos-hiro-draw-in-bounds.patch

diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
index f6decae52c64..039ed84b00b6 100644
--- a/pkgs/by-name/bs/bsnes-hd/package.nix
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -43,6 +43,12 @@ stdenv.mkDerivation {
     # to $out, so this will result in the .app ending up in the Applications
     # directory in the current nix profile.
     ./patches/0001-macos-copy-app-to-prefix.patch
+
+    # hiro's Cocoa label and viewport fill their dirty rect, which on macOS 14+
+    # can be the whole window, painting over the video. Fill only their own
+    # bounds, as in
+    # https://github.com/ares-emulator/ares/commit/693447d0e038188035d81e3d0d54c404e494efb1
+    ./patches/0002-macos-hiro-draw-in-bounds.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/bs/bsnes-hd/patches/0002-macos-hiro-draw-in-bounds.patch b/pkgs/by-name/bs/bsnes-hd/patches/0002-macos-hiro-draw-in-bounds.patch
new file mode 100644
index 000000000000..50351a06fefd
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/patches/0002-macos-hiro-draw-in-bounds.patch
@@ -0,0 +1,26 @@
+diff --git a/hiro/cocoa/widget/label.cpp b/hiro/cocoa/widget/label.cpp
+index 6fbe707..1e6bcff 100644
+--- a/hiro/cocoa/widget/label.cpp
++++ b/hiro/cocoa/widget/label.cpp
+@@ -19,7 +19,7 @@
+   if(auto backgroundColor = label->backgroundColor()) {
+     NSColor* color = NSMakeColor(backgroundColor);
+     [color setFill];
+-    NSRectFill(dirtyRect);
++    NSRectFill([self bounds]);
+   }
+ 
+   NSFont* font = hiro::pFont::create(label->font(true));
+diff --git a/hiro/cocoa/widget/viewport.cpp b/hiro/cocoa/widget/viewport.cpp
+index 51cfe59..35b43ba 100644
+--- a/hiro/cocoa/widget/viewport.cpp
++++ b/hiro/cocoa/widget/viewport.cpp
+@@ -17,7 +17,7 @@
+ 
+ -(void) drawRect:(NSRect)rect {
+   [[NSColor blackColor] setFill];
+-  NSRectFillUsingOperation(rect, NSCompositeSourceOver);
++  NSRectFillUsingOperation([self bounds], NSCompositeSourceOver);
+ }
+ 
+ -(BOOL) acceptsFirstResponder {
