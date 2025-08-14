From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gnuradio.pkgs.mkDerivation: nixfmt
Date: Thu, 14 Aug 2025 20:46:07 +0000
Message-ID: <433777.patch.b8ff9a4c507c@nixpkgs.nixlore.dev>
In-Reply-To: <433777@nixpkgs.nixlore.dev>
References: <433777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433777/commits/b8ff9a4c507c78a2b32b36ff328035568d364701
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnuradio-modules/mkDerivation.nix         | 59 ++++++++++---------
 1 file changed, 30 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
index b18e24b6a2bc..7a3b32563d10 100644
--- a/pkgs/development/gnuradio-modules/mkDerivation.nix
+++ b/pkgs/development/gnuradio-modules/mkDerivation.nix
@@ -8,37 +8,38 @@ mkDerivation:
 args:
 
 let
-# Common validation and processing logic
-processArgs = args:
-# Check if it's supposed to not get built for the current gnuradio version
-if (builtins.hasAttr "disabled" args) && args.disabled then
-  let
-    name = args.name or "${args.pname}";
-  in
-  throw "Package ${name} is incompatible with GNURadio ${unwrapped.versionAttr.major}"
-else
+  # Common validation and processing logic
+  processArgs =
+    args:
+    # Check if it's supposed to not get built for the current gnuradio version
+    if (builtins.hasAttr "disabled" args) && args.disabled then
+      let
+        name = args.name or "${args.pname}";
+      in
+      throw "Package ${name} is incompatible with GNURadio ${unwrapped.versionAttr.major}"
+    else
 
-if builtins.hasAttr "disabledForGRafter" args then
-  throw ''
-    `disabledForGRafter` is superseded by `disabled`.
-    Use `disabled = gnuradioAtLeast "${args.disabledForGRafter}";` instead.
-  ''
-else
+    if builtins.hasAttr "disabledForGRafter" args then
+      throw ''
+        `disabledForGRafter` is superseded by `disabled`.
+        Use `disabled = gnuradioAtLeast "${args.disabledForGRafter}";` instead.
+      ''
+    else
 
-  let
-    args_ = {
-      enableParallelBuilding = args.enableParallelBuilding or true;
-      nativeBuildInputs = (args.nativeBuildInputs or [ ]);
-      # We add gnuradio and volk itself by default - most gnuradio based packages
-      # will not consider it a dependency worth mentioning and it will almost
-      # always be needed
-      buildInputs = (args.buildInputs or [ ]) ++ [
-        unwrapped
-        unwrapped.volk
-      ];
-    };
-  in
-  args // args_;
+      let
+        args_ = {
+          enableParallelBuilding = args.enableParallelBuilding or true;
+          nativeBuildInputs = (args.nativeBuildInputs or [ ]);
+          # We add gnuradio and volk itself by default - most gnuradio based packages
+          # will not consider it a dependency worth mentioning and it will almost
+          # always be needed
+          buildInputs = (args.buildInputs or [ ]) ++ [
+            unwrapped
+            unwrapped.volk
+          ];
+        };
+      in
+      args // args_;
 
 in
 if builtins.isFunction args then
