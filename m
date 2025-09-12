From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Fri, 12 Sep 2025 15:51:48 +0000
Message-ID: <442049.c3285815434@nixpkgs.nixlore.dev>
In-Reply-To: <442049@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#issuecomment-3285815434
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here ya go:
```patch
diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
index faa3339c2d..7e1b12cac7 100644
--- a/pkgs/by-name/au/audiomatch/package.nix
+++ b/pkgs/by-name/au/audiomatch/package.nix
@@ -1,28 +1,46 @@
 {
   lib,
+  fetchFromGitHub,
   chromaprint,
-  fetchurl,
-  python313Packages,
+  python3Packages,
 }:
-python313Packages.buildPythonPackage {
+python3Packages.buildPythonPackage rec {
+  pname = "audiomatch";
   version = "0.2.2";
-  pname = "audiomatch";
-  format = "wheel";
-  dependencies = [ chromaprint ];
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/3b/ae/0386e70df1ebfd27962c395dc1ac2f19c0c93d9536c098ee1178a714bb05/audiomatch-0.2.2-cp38-cp38-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_12_x86_64.manylinux2010_x86_64.whl";
-    hash = "sha256:1fjjzpgng19alv4q5kqqx2vc40vc2v4mrjrf1hrslhc7ni1xlkn7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "unmade";
+    repo = "audiomatch";
+    tag = version;
+    hash = "sha256-I7gTP2lwg4EDNmI+tVmI721/nEDShb7q21tD9tRbskY=";
   };
 
+  postPatch = ''
+      substituteInPlace pyproject.toml \
+       --replace-fail 'poetry>=0.12,<1.0' "poetry-core" \
+       --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
+
+      substituteInPlace src/audiomatch/fingerprints.py \
+       --replace-fail 'fpcalc' '${lib.getExe chromaprint}'
+    '';
+
+  build-system = [
+    python3Packages.poetry-core
+    python3Packages.distutils
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
   meta = {
     homepage = "https://github.com/unmade/audiomatch";
     description = "A small command-line tool to find similar audio files";
+    changelog = "https://github.com/unmade/audiomatch/releases/tag/${version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     mainProgram = "audiomatch";
     maintainers = with lib.maintainers; [ leha44581 ];
   };
 }
-# Special thanks to
-# Notarin Steele
-# llakala
```
