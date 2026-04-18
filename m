From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agent-browser: 0.25.4 -> 0.27.0
Date: Sat, 18 Apr 2026 02:05:09 +0000
Message-ID: <511044.rc3104271068@nixpkgs.nixlore.dev>
In-Reply-To: <511044.patch.a188eba4c634@nixpkgs.nixlore.dev>
References: <511044@nixpkgs.nixlore.dev> <511044.patch.a188eba4c634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511044#discussion_r3104271068
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -80,15 +81,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      chmod u+w source/packages/dashboard
>      cp -r ${dashboard} source/packages/dashboard/out
>    '';
>  
> -  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +  nativeCheckInputs = [
> +    # doctor::helpers::which_exists spawns the external `which` binary
> +    which

This is also required at runtime, so we should straight substituteInPlace "which" with the full path.
