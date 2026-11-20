From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cloudpickle: 3.1.2 -> 3.1.3
Date: Fri, 20 Nov 2026 13:12:38 +0000
Message-ID: <590487.rc4642838624@nixpkgs.nixlore.dev>
In-Reply-To: <590487.patch.32bb82f27e3c@nixpkgs.nixlore.dev>
References: <590487@nixpkgs.nixlore.dev> <590487.patch.32bb82f27e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590487#discussion_r4642838624
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120131238.GwZyE_nrEWRR5ESbLHWkCUb4VlO8buUlx3Q082W0es8@z>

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

would it be better to skip affected tests instead? cc @GaetanLepage
