From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 11:32:10 +0000
Message-ID: <457204.rc2481122515@nixpkgs.nixlore.dev>
In-Reply-To: <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2481122515
X-GitHub-Login: MattSturgeon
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

I'd feel more comfortable passing around a JSON string.

`toPretty` is great for printing nix values, but it doesn't make any guarantees that the printed value will be 100% accurate. It's more intended for printing values in error messages and debugging.

If we're assuming the extra config is something that can be represented as plain data (which it should be), then we can be explicit about that and use `toJSON`, `fromJSON`, and `--argstr`.
