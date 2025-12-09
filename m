From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 15:10:46 +0000
Message-ID: <469177.rc2603079307@nixpkgs.nixlore.dev>
In-Reply-To: <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev> <469177.patch.8ca02f1a5be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#discussion_r2603079307
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
> @@ -4,32 +4,30 @@
> [...]
>      lwt
> -    alcotest
>    ];
>  
> +  # The tests depend on prometheus-app, which in turn depends on this package
> +  # To avoid an infinite recursion, tests are run in the prometheus-app package
> +  doCheck = false;
> +

```suggestion
```

not needed as the test is only set to run with prometheus-app

https://github.com/mirage/prometheus/blob/v1.3/tests/dune#L3
