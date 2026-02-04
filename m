From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sitespeed-io: dependency systemd-minimal-libs-257.6 not available
Date: Wed, 04 Feb 2026 18:58:23 +0000
Message-ID: <431110.c3849202617@nixpkgs.nixlore.dev>
In-Reply-To: <431110@nixpkgs.nixlore.dev>
References: <431110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431110#issuecomment-3849202617
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency was added in https://github.com/NixOS/nixpkgs/pull/396648 by @antonmosich. Maybe it should be conditional?

```patch
diff --git a/pkgs/by-name/si/sitespeed-io/package.nix b/pkgs/by-name/si/sitespeed-io/package.nix
index 0173b666fdc6..7b00f7f84f5a 100644
--- a/pkgs/by-name/si/sitespeed-io/package.nix
+++ b/pkgs/by-name/si/sitespeed-io/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
   coreutils,
   ffmpeg-headless,
@@ -43,9 +44,7 @@ buildNpmPackage (finalAttrs: {
     EDGEDRIVER_SKIP_DOWNLOAD = true;
   };
 
-  buildInputs = [
-    systemdLibs
-  ];
+  buildInputs = lib.optional systemdSupport systemdLibs;
 
   dontNpmBuild = true;
   npmInstallFlags = [ "--omit=dev" ];
```
