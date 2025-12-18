From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] input-remapper: use versionCheckHook
Date: Thu, 18 Dec 2025 10:39:41 +0000
Message-ID: <471966.patch.7a140832e209@nixpkgs.nixlore.dev>
In-Reply-To: <471966@nixpkgs.nixlore.dev>
References: <471966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471966/commits/7a140832e209decb59711712b0912d56ce96647e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/input-remapper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index dcd83870d094..6a27efe55775 100644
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
