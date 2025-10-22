From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Wed, 22 Oct 2025 13:35:59 +0000
Message-ID: <453928.rc2452130700@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2451999502@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2451999502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2452130700
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell --pure -i python3 -p nix cacert nixfmt-rfc-style 'python3.withPackages (ps: [ ps.requests ])'

Should we also remove the `--pure` flag here?

```
> nix-shell maintainers/scripts/update.nix --argstr package dprint-plugins.g-plane-pretty_yaml

Going to be running update for following packages:
 - g-plane-pretty_yaml-0.5.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - g-plane-pretty_yaml-0.5.1: UPDATING ...
 - g-plane-pretty_yaml-0.5.1: ERROR

--- SHOWING ERROR LOG FOR g-plane-pretty_yaml-0.5.1 ----------------------

path is '/nix/store/j9k82k78jpb2jcdk38zqd4m96fz0gafk-typescript-0.95.11.wasm'
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh: line 1: nixfmt: command not found
error: writing to file: Broken pipe
Traceback (most recent call last):
```
