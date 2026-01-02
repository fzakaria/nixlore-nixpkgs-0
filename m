From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Fri, 02 Jan 2026 20:25:21 +0000
Message-ID: <475536.c3706170982@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3706170982
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually specifying GCC 14 fixes the build, but I'm not sure if this is a recommended practice:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 200bb64670e8..55e8719365a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14063,4 +14063,8 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  zfp = callPackage ../by-name/zf/zfp/package.nix {
+    stdenv = if config.cudaSupport && stdenv.cc.isGNU then gcc14Stdenv else stdenv;
+  };
 }
```
