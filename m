From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Fri, 13 Nov 2026 15:21:09 +0000
Message-ID: <552387.rc4565132669@nixpkgs.nixlore.dev>
In-Reply-To: <552387.rc4543970752@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.rc4543970752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r4565132669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,87 +87,47 @@ let
> [...]
>  
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    inherit (finalAttrs) frontend;
> +    inherit pythonPackages;
> +    python = python3Packages.python.withPackages (_: finalAttrs.passthru.pythonPackages);

🤔 yeah, we could do it in a let in inside finalAttrs but that is more or less the same.
