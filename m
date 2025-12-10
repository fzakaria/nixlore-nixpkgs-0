From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Wed, 10 Dec 2025 10:07:02 +0000
Message-ID: <469177.rc2605999361@nixpkgs.nixlore.dev>
In-Reply-To: <469177.rc2603067577@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev> <469177.rc2603067577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#discussion_r2605999361
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
> @@ -4,32 +4,30 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "prometheus";
> -  version = "1.2";
> +  version = "1.3";
>  
>    src = fetchurl {

right... tbz version added version string to dune-project and opam file

please ignore my previous comment and revert to tbz url

sorry!
```console
$ diff -r tbz/prometheus-1.3/ tgz/prometheus-1.3/
diff -r tbz/prometheus-1.3/dune-project tgz/prometheus-1.3/dune-project
3d2
< (version v1.3)
diff -r tbz/prometheus-1.3/prometheus-app.opam tgz/prometheus-1.3/prometheus-app.opam
1d0
< version: "1.3"
48c47
< dev-repo: "git+https://github.com/mirage/prometheus.git"
\ No newline at end of file
---
> dev-repo: "git+https://github.com/mirage/prometheus.git"
diff -r tbz/prometheus-1.3/prometheus.opam tgz/prometheus-1.3/prometheus.opam
1d0
< version: "1.3"
31c30
< """
\ No newline at end of file
---
> """
```
