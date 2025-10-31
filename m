From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 22:55:37 +0000
Message-ID: <457204.rc2482866140@nixpkgs.nixlore.dev>
In-Reply-To: <457204.rc2481122515@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.rc2481122515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2482866140
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -66,6 +67,9 @@ let
>              "$src/ci/eval/attrpaths.nix" \
>              -A paths \
>              -I "$src" \
> +            --arg extraNixpkgsConfig "${
> +              lib.generators.toPretty { multiline = false; } extraNixpkgsConfig
> +            }" \

@wolfgangwalther what is your opinion on this?

- Solution A: passing raw nix strings via `--arg`
  - Pros: syntax is more user friendly (`--arg extraNixpkgsConfig "{ cudaSupport = true; }"`)
  - Cons: relies on `lib.generators.toPretty` to serialize the value in `default.nix`. `toPretty` is not meant to be a proper serializer.
- Solution B: using JSON as a (de)serializer (and thus use `--argstr`)
  - Pros: more robust
  - Cons: less user friendly (`--argstr extraNixpkgsConfig '{ "cudaSupport": true }'`)
