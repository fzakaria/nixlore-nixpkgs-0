From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixiecore: Fix preBuild hook check for go-modules vs main build stages
Date: Tue, 27 Oct 2026 19:31:08 +0000
Message-ID: <518424.c6451591141@nixpkgs.nixlore.dev>
In-Reply-To: <518424@nixpkgs.nixlore.dev>
References: <518424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518424#issuecomment-6451591141
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I be able to reproduce the issue with:
```diff
diff --git a/pkgs/by-name/pi/pixiecore/package.nix b/pkgs/by-name/pi/pixiecore/package.nix
index 80d1a95bc6..dbed16aaa2 100644
--- a/pkgs/by-name/pi/pixiecore/package.nix
+++ b/pkgs/by-name/pi/pixiecore/package.nix
@@ -45,7 +45,7 @@
     perl
     go-bindata
   ];
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" "-isystem /nix/store/fcn7j45ia0vf1x6cjbmmff725xza1l4b-libxcrypt-4.5.2/include" ];
   preBuild = lib.optionalString rebuildIpxe ''
     # don't run in our go-modules phase but only in the normal build phase
     if echo $NIX_CFLAGS_COMPILE | grep -q xz; then
```
