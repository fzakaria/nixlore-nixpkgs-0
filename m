From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Thu, 20 Nov 2025 09:43:27 +0000
Message-ID: <445206.rc2545140054@nixpkgs.nixlore.dev>
In-Reply-To: <445206.rc2544977487@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.rc2544977487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2545140054
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  # remove docs to prevent pulling unnecessary dependencies during check phase
> +  postUnpack = ''
> +    rm -r $sourceRoot/{book,www}
> +  '';
> +
> +  propagatedBuildInputs = [

I’d be fine with removing this section since we are basically only using this (raven) as a “namespace”

Upstream did declare raven to depend on all subpackages but dune doesn’t really pull anything in
