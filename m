From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] input-remapper: use versionCheckHook
Date: Fri, 19 Dec 2025 19:35:12 +0000
Message-ID: <472487.patch.1f64bd1cd8a4@nixpkgs.nixlore.dev>
In-Reply-To: <472487@nixpkgs.nixlore.dev>
References: <472487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472487/commits/1f64bd1cd8a4b8d379f6750eba1cdabb6bbbf081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a140832e209decb59711712b0912d56ce96647e)
---
 pkgs/tools/inputmethods/input-remapper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index 97f013c9aa8a..1c12fd3425ce 100644
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ b/pkgs/tools/inputmethods/input-remapper/default.nix
@@ -20,6 +20,7 @@
   gtksourceview4,
   bash,
   udevCheckHook,
+  versionCheckHook,
   nixosTests,
   # Change the default log level to debug for easier debugging of package issues
   withDebugLogLevel ? false,
@@ -83,9 +84,12 @@ in
   # buildPythonApplication maps nativeCheckInputs to nativeInstallCheckInputs.
   nativeCheckInputs = [
     udevCheckHook
+    versionCheckHook
   ]
   ++ lib.optionals withDoCheck [ psutil ];
 
+  versionCheckProgram = "${placeholder "out"}/bin/input-remapper-control";
+
   pythonImportsCheck = [
     "evdev"
     "inputremapper"
