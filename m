From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyprland: fail to launch pypr binary
Date: Sat, 29 Nov 2025 23:02:46 +0000
Message-ID: <466040.c3592008877@nixpkgs.nixlore.dev>
In-Reply-To: <466040@nixpkgs.nixlore.dev>
References: <466040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466040#issuecomment-3592008877
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried more than 10 builds but I can't seem to replace the "unknown" values from the end result. I have patched hyprland as follows:
```
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index ea7641639e2d..6ef90b0ea38c 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -101,6 +101,21 @@ customStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Lr8kwriXtUxjYsi1sGRMIR2LZilgrxYQA1TTmbpSJ+g=";
   };
 
+  # These substitutions set the version info at compile time.
+  # The version 0.52.1 has these hardcoded in the project's CMakeLists.txt.
+  # Upstream has changed once again how they deal with the version info
+  # (see CMakeLists.txt in the master branch or in releases newer than 0.52.1).
+  # Therefore these need to be adjusted/removed at next version update.
+  prePatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(GIT_COMMIT_HASH "unknown")' 'set(GIT_COMMIT_HASH "${info.commit_hash}")' \
+      --replace-fail 'set(GIT_BRANCH "unknown")' 'set(GIT_BRANCH "${info.branch}")' \
+      --replace-fail 'set(GIT_COMMIT_MESSAGE "unknown")' 'set(GIT_COMMIT_MESSAGE "${info.commit_message}")' \
+      --replace-fail 'set(GIT_COMMIT_DATE "unknown")' 'set(GIT_COMMIT_DATE "${info.date}")' \
+      --replace-fail 'set(GIT_DIRTY "unknown")' 'set(GIT_DIRTY "")' \
+      --replace-fail 'set(GIT_TAG "unknown")' 'set(GIT_TAG "${info.tag}")'
+  '';
+
   postPatch = ''
     # Fix hardcoded paths to /usr installation
     sed -i "s#/usr#$out#" src/render/OpenGL.cpp
@@ -109,14 +124,15 @@ customStdenv.mkDerivation (finalAttrs: {
     sed -i "s#@PREFIX@/##g" hyprland.pc.in
   '';
 
-  # variables used by generateVersion.sh script, and shown in `hyprctl version`
-  BRANCH = info.branch;
-  COMMITS = info.commit_hash;
-  DATE = info.date;
-  DIRTY = "";
-  HASH = info.commit_hash;
-  MESSAGE = info.commit_message;
-  TAG = info.tag;
+  # variables used in CMakeLists.txt, and shown in `hyprctl version`
+  # used by hyprland version > 0.52.1
+  GIT_BRANCH = info.branch;
+  GIT_COMMITS = info.commit_hash;
+  GIT_DATE = info.date;
+  GIT_DIRTY = "";
+  GIT_HASH = info.commit_hash;
+  GIT_MESSAGE = info.commit_message;
+  GIT_TAG = info.tag;
 
   depsBuildBuild = [
     # to find wayland-scanner when cross-compiling
```

I have looked at:
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/hy/hyprland/package.nix
* https://github.com/hyprwm/Hyprland/blob/v0.52.1/CMakeLists.txt
* https://github.com/hyprwm/Hyprland/blob/v0.52.1/nix/default.nix

I tried to search-and-replace "unknown" with the versions using "substituteInPlace", tried building removing the "git" dependancy, and still can't figure out what I am missing. The result always ends with unknown version.

Any help is highly appreciated.
