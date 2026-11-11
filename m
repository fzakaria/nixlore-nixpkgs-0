From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Wed, 11 Nov 2026 23:11:23 +0000
Message-ID: <552387.rc4544251903@nixpkgs.nixlore.dev>
In-Reply-To: <552387.rc4543970752@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.rc4543970752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r4544251903
X-GitHub-Login: onatustun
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

I put it in passthru so it goes through finalAttrs. If the logic is in the let in wont python always use the original pythonPackages list?
