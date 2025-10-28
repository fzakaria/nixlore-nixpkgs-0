From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Tue, 28 Oct 2025 15:55:16 +0000
Message-ID: <456226.rc2470118922@nixpkgs.nixlore.dev>
In-Reply-To: <456226.patch.92f45c5d8879@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev> <456226.patch.92f45c5d8879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#discussion_r2470118922
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -4,26 +4,92 @@
> [...]
> +        argsWithDefault = allDefaults // argsGot;
> +        applyFetchGitExclusion = lib.flip removeAttrs excludeFetchGitArgNames;
> +      in
> +      f (
> +        (lib.filterAttrs (n: _: !(allDefaults ? ${n})) args)
> +        // {
> +          useFetchGit =
> +            with argsWithDefault;

Let's not use `with` here: it obscures what's going on.
