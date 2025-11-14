From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Fri, 14 Nov 2025 11:01:21 +0000
Message-ID: <454660.rc2527087936@nixpkgs.nixlore.dev>
In-Reply-To: <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2527087936
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -11,28 +11,20 @@
> [...]
> -  version = "1.10.6";
> -  format = "setuptools";
> +  version = "1.13.17";
> +
> +  pyproject = true;
> +  build-system = [ python3.pkgs.setuptools ];
>  
>    disabled = !stdenv.hostPlatform.isLinux;

This means that Darwin is also disabled, but it's still supported in `meta.platforms`. Maybe we can try building it on Darwin, or we just remove it from platforms.
