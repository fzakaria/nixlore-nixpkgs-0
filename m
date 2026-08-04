From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Tue, 04 Aug 2026 12:34:22 +0000
Message-ID: <548621.rc3712499468@nixpkgs.nixlore.dev>
In-Reply-To: <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3712499468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -177,6 +274,10 @@ python3.pkgs.buildPythonApplication rec {
>  
>    setupHook = ./setup-hook.sh;
>    env.hostPlatform = stdenv.targetPlatform.system;
> +  passthru.tests = {
> +    extraTests1 = meson.override { _extraTests = 1; };
> +    extraTests2 = meson.override { _extraTests = 2; };

I'm not sure I get why we need to have both of these?  I understand having 0 and 2, but what's the point of 1?
