From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 12:18:15 +0000
Message-ID: <457204.rc2481225395@nixpkgs.nixlore.dev>
In-Reply-To: <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2481225395
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -66,6 +67,7 @@ let
>              "$src/ci/eval/attrpaths.nix" \
>              -A paths \
>              -I "$src" \
> +            --argstr extraNixpkgsConfig "${builtins.toJSON extraNixpkgsConfig}" \

Here we can either pass `env.extraNixpkgsConfig` to `runCommand` to get a shell var, or we can use `lib.escapeShellArg` or `lib.toShellVars` to handle escaping the string.

Just wrapping it in quotes manually is not enough.
