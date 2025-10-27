From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-ptime: 5.1.0 -> 5.2.0
Date: Mon, 27 Oct 2025 17:04:05 +0000
Message-ID: <455179.rc2466429142@nixpkgs.nixlore.dev>
In-Reply-To: <455179.rc2460568633@nixpkgs.nixlore.dev>
References: <455179@nixpkgs.nixlore.dev> <455179.rc2460568633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455179#discussion_r2466429142
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
> @@ -12,15 +12,19 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "robur-coop";
> +    repo = "http-mirage-client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-p+EWYjN2L6cDEAU3qARABIuKj/T6jHWagVlUzPTLBAc=";
>    };

sorry for hanging onto this even this PR's merged :) i had a little more time today to dig into this:

so most likely, the tbz archives are generated with [dune-release](https://github.com/tarides/dune-release)

dune-release can tag and upload archived repo src by [directly calling git](https://github.com/tarides/dune-release/blob/c70799de1744372d86c53450d2129be3c676f1e2/lib/vcs.ml#L127) (for tagging) and [gh api](https://github.com/tarides/dune-release/blob/c70799de1744372d86c53450d2129be3c676f1e2/lib/github_v3_api.ml#L68) (for uploading) to create a release (hg is also supported by lets only consider git for now)

after skimming through the implementation and giving the assuming of target repo is in a "clean state", dune-release created tbz archive should be contain the exact same content as github generated archive tarball

```coq
Admitted.
```
