From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Wed, 22 Oct 2025 12:55:26 +0000
Message-ID: <453928.rc2451999502@nixpkgs.nixlore.dev>
In-Reply-To: <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2451999502
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell --pure -i python3 -p nix cacert nixfmt-rfc-style 'python3.withPackages (ps: [ ps.requests ])'

We removed `nixfmt` from update script shebangs on purpose, because this is not sufficient in the general case.

You are expected to be in a `nix-shell` session with `treefmt` / `nixfmt` (with the correct configuration!) available, to run update scripts.

See #433588 and the related PRs.


```suggestion
#!nix-shell --pure -i python3 -p nix cacert 'python3.withPackages (ps: [ ps.requests ])'
```
