From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manim-slides: Add basic test
Date: Thu, 25 Sep 2025 09:46:16 +0000
Message-ID: <445993.patch.d19cfc7ca6fd@nixpkgs.nixlore.dev>
In-Reply-To: <445993@nixpkgs.nixlore.dev>
References: <445993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445993/commits/d19cfc7ca6fd13a578301bc11ac9a0c905a86b4e
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should prevent further regressions in the future
---
 pkgs/top-level/all-packages.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a95aa07adee..e04712b564c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11651,6 +11651,48 @@ with pkgs;
     (python3Packages.toPythonApplication python3Packages.manim-slides).overridePythonAttrs
       (oldAttrs: {
         dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.pyqt6-full;
+
+        passthru = {
+          tests = {
+            hello-world = testers.runCommand {
+              name = "hello-manim-slides";
+
+              nativeBuildInputs = [
+                pkgs.manim-slides
+              ];
+
+              script = ''
+                set -euo pipefail
+
+                cat > example.py <<- EOF
+                from manim import *  # or: from manimlib import *
+
+                from manim_slides import Slide
+
+
+                class BasicExample(Slide):
+                    def construct(self):
+                        circle = Circle(radius=3, color=BLUE)
+                        dot = Dot()
+
+                        self.play(GrowFromCenter(circle))
+                        self.next_slide()  # Waits user to press continue to go to the next slide
+
+                        self.next_slide(loop=True)  # Start loop
+                        self.play(MoveAlongPath(dot, circle), run_time=2, rate_func=linear)
+                        self.next_slide()  # This will start a new non-looping slide
+
+                        self.play(dot.animate.move_to(ORIGIN))
+                EOF
+
+                manim-slides render example.py
+                manim-slides present BasicExample
+
+                touch $out
+              '';
+            };
+          };
+        };
       });
 
   manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
