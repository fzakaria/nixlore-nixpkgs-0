From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Fri, 24 Jul 2026 05:44:08 +0000
Message-ID: <502031.rc3643177139@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc3637555036@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc3637555036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3643177139
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,47 @@
> [...]
> +    hash = "sha256-V4lG47vn+nXa1H8Tp/RsZ2KUk7HhojrzNZQBlnWL1eE=";
>    };
>  
> -  pythonRelaxDeps = [
> -    "pydantic"
> -    "urllib3"
> +  # The stale 0.5.x upper bound excludes the compatible 0.7 release.
> +  pythonRelaxDeps = [ "prometheus-api-client" ];

Done. I changed this to a multiline list and moved the rationale next to `prometheus-api-client`. The relaxation is still required because upstream's `<0.6` constraint rejects the 0.7.2 version in nixpkgs.
