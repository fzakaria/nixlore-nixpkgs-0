From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Fri, 14 Nov 2025 18:09:59 +0000
Message-ID: <454660.rc2528460237@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2527087936@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2527087936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2528460237
X-GitHub-Login: EclStas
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

Great point, thanks for catching that. I'm going to try removing this and adding some more platforms where I believe `chipsec` should work with the "no driver" mode.
