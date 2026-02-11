From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 14:52:08 +0000
Message-ID: <489429.rc2793731296@nixpkgs.nixlore.dev>
In-Reply-To: <489429.patch.aa5281f89b04@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev> <489429.patch.aa5281f89b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429#discussion_r2793731296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -97,16 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

I would rather have this check as a separate task, like it currently is via `testers.testVersion`. I don't want the entire build to fail just because someone forgot to change a version value somewhere (either upstream, or while locally overriding).
