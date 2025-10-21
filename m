From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 12:11:15 +0000
Message-ID: <453928.rc2447935847@nixpkgs.nixlore.dev>
In-Reply-To: <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447935847
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell --pure -i python -p nix cacert nixfmt 'python3.withPackages (ps: [ ps.requests ])'

```suggestion
#!nix-shell --pure -i python3 -p nix cacert nixfmt 'python3.withPackages (ps: [ ps.requests ])'
```

This change is not directly related to the current PR, but I am concerned that this usage of `python` might be pointing to Python 2. Is this intended to refer to Python 3?
