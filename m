From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:52:22 +0000
Message-ID: <505237.rc4068539754@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068539754
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      hash = "sha256-9lYlcaU0BoHqYB1riS3IzERMtbL5/xZDl9c7v+15DHQ=";
> +    })
> +  ];
> +
> +  preCheck = ''
> +    # Python tests import gz-math bindings, which live in Nix store paths
> +    # not on any default search path in the sandbox.
> +    export PYTHONPATH=${gz-math}/lib/python/:$PYTHONPATH

Almost certainly a result of missing `gz-math` in `checkInputs`
