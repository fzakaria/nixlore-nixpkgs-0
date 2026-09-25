From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Fri, 25 Sep 2026 17:03:12 +0000
Message-ID: <524484.rc4106817214@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4106817214
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -0,0 +1,95 @@
> [...]
> +      owner = "ml-explore";
> +      repo = "mlx";
> +      tag = "v${finalAttrs.version}";
> +      hash = wheelSources.testSourceHash;
> +    };
> +  };
> +
> +  passthru.tests = callPackage ./tests.nix {

`nixpkgs-review` caught smth here. This should be:

```nix
  passthru.tests.mlxTest = (callPackage ./tests.nix {
    mlx = finalAttrs.finalPackage;
    metalSupport = true;
    src = finalAttrs.passthru.srcs.testSource;
  }).mlxTest;
```

(same in `default.nix`).
