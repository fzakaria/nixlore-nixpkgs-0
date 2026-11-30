From: "Filippo-Galli" <Filippo-Galli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cloudpickle: 3.1.2 -> 3.1.3
Date: Mon, 30 Nov 2026 21:20:02 +0000
Message-ID: <590487.rc4745655477@nixpkgs.nixlore.dev>
In-Reply-To: <590487.rc4642838624@nixpkgs.nixlore.dev>
References: <590487@nixpkgs.nixlore.dev> <590487.rc4642838624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590487#discussion_r4745655477
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
> @@ -7,40 +7,45 @@
> [...]
>  
>    build-system = [ flit-core ];
>  
> +  # Needed to avoid "ModuleNotFoundError: No module named 'psutil'" in tests
> +  # not using only pythonpath but appending it env["PYTHONPATH"]
> +  postPatch = ''
> +    substituteInPlace tests/testutils.py \
> +      --replace-fail 'env["PYTHONPATH"] = pythonpath' 'env["PYTHONPATH"] = ":".join(filter(None, [pythonpath, env.get("PYTHONPATH")]))'

Thanks for the fast response. Better to avoid them even if is only a matter of path? @GaetanLepage
