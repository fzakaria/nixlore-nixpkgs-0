From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Sun, 25 Jan 2026 15:13:07 +0000
Message-ID: <476301.rc2725613901@nixpkgs.nixlore.dev>
In-Reply-To: <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2725613901
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -21,5 +25,12 @@ makeScopeWithSplicing' {
>        # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
>        newlib-cygwin-nobin = callPackage ./newlib-cygwin/nobin.nix { };
>        newlib-cygwin-headers = callPackage ./newlib-cygwin { headersOnly = true; };
> +
> +      cygwinDllLinkHook = makeSetupHook {
> +        name = "cygwin-dll-link-hook";
> +        substitutions = {
> +          objdump = "${lib.getBin binutils-unwrapped}/${stdenv.targetPlatform.config}/bin/objdump";

This is a little awkward, but it should work in both cross and native, and it can't use the wrapped bintools here because of cycles.
