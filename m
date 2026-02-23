From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.scikit-build-core: clean up rebuild avoidance
Date: Mon, 23 Feb 2026 13:51:00 +0000
Message-ID: <492086.c3944902323@nixpkgs.nixlore.dev>
In-Reply-To: <492086@nixpkgs.nixlore.dev>
References: <492086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492086#issuecomment-3944902323
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github keeps rendering the diff wrong....

```diff
diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index b4f68998eb7f..c0ee37ecae8e 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -39,8 +38,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-zBTDacTkeclz+/X0SUl1xkxLz4zsfeLOD4Ew0V1Y1iU=";
   };

-  # TODO: Rebuild avoidance; clean up on `staging`.
-  ${if stdenv.hostPlatform.isDarwin then "patches" else null} = [
+  patches = [
     # Backport an upstream commit to fix the tests on Darwin.
     (fetchpatch {
       url = "https://github.com/scikit-build/scikit-build-core/commit/c30f52a3b2bd01dc05f23d3b89332c213006afe0.patch";
```
