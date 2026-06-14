From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: enable strict deps and structured attrs
Date: Sun, 14 Jun 2026 02:18:16 +0000
Message-ID: <531536.patch.32c2e0c69e9d@nixpkgs.nixlore.dev>
In-Reply-To: <531536@nixpkgs.nixlore.dev>
References: <531536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531536/commits/32c2e0c69e9d94aea52801fbde839175a1749215
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/engine/default.nix | 3 +++
 pkgs/development/compilers/flutter/flutter.nix        | 2 ++
 pkgs/development/compilers/flutter/wrapper.nix        | 3 +++
 3 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/flutter/engine/default.nix b/pkgs/development/compilers/flutter/engine/default.nix
index 0821bce822a5..ca6684d00e9e 100644
--- a/pkgs/development/compilers/flutter/engine/default.nix
+++ b/pkgs/development/compilers/flutter/engine/default.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (
     inherit url runtimeModes altRuntimeMode;
     inherit (runtimeModesBuilds.${mainRuntimeMode}) version src meta;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     dontUnpack = true;
     dontBuild = true;
 
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index e14f5948fc0b..887c963b7de3 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -74,6 +74,8 @@ let
       installShellFiles
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+
+    __structuredAttrs = true;
     strictDeps = true;
 
     preConfigure = ''
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index f9009186364f..250c79afb0c4 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -147,6 +147,9 @@ in
     pname = "flutter-wrapped";
     inherit (flutter) version;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       makeWrapper
     ]
