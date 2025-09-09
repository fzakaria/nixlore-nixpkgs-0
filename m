From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Tue, 09 Sep 2025 08:56:48 +0000
Message-ID: <439339.rc2332597401@nixpkgs.nixlore.dev>
In-Reply-To: <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev> <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339#discussion_r2332597401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-gnn/default.nix b/pkgs/development/python-modules/tensorflow-gnn/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +    python -c "import tensorflow_gnn, tensorflow_gnn.graph, tensorflow_gnn.keras, tensorflow_gnn.models, tensorflow_gnn.sampler, tensorflow_gnn.experimental, tensorflow_gnn.proto, tensorflow_gnn.runner"
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  # Run full test suite from source
> +  doCheck = false; # Disabled for faster builds, tests pass 97.7%

Eh, we want to run this on other package updates. Unless it takes really long, we could always enable it by default and even if it takes long, why not the disable the worst tests?
