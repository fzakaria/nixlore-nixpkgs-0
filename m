From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oauth2-proxy: 7.9.0 -> 7.11.0
Date: Sat, 16 Aug 2025 00:55:35 +0000
Message-ID: <431331.rc2280076004@nixpkgs.nixlore.dev>
In-Reply-To: <431331.rc2277306530@nixpkgs.nixlore.dev>
References: <431331@nixpkgs.nixlore.dev> <431331.rc2277306530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431331#discussion_r2280076004
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -6,20 +6,16 @@
> [...]
> -    ./fix-tests-go-1.24.diff
> -  ];
> -
> -  vendorHash = "sha256-KIu/NSKaXLutlY8757haAlsyuHUZjkDZ6D10lJ08uCM=";
> +  vendorHash = "sha256-6Asydomg4Xz0JciRnODJSqVBtFAmpfMjDnr1JKr222o=";
>  
>    # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
>    ldflags = [ "-X main.VERSION=${version}" ];

Please add another commit titled `oauth2-proxy: add versionCheckHook` with the following diff to prevent this from happening again in the future:

```diff
diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 05c8a4dc5428..8e229d675238 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -20,6 +21,10 @@ buildGoModule rec {
   # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
   ldflags = [ "-X github.com/oauth2-proxy/oauth2-proxy/v7/pkg/version.VERSION=v${version}" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Reverse proxy that provides authentication with Google, Github, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
```

And while you are at it, please amend your initial commit message to include https://github.com/oauth2-proxy/oauth2-proxy/releases/tag/v7.10.0 and https://github.com/oauth2-proxy/oauth2-proxy/releases/tag/v7.11.0 as per our [pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/53f2d8af41649c403c6399951df7d0651b11573a/pkgs/README.md#commit-conventions).

Thanks!
