From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 14 Jun 2026 21:55:38 +0000
Message-ID: <487838.rc3410321749@nixpkgs.nixlore.dev>
In-Reply-To: <487838.patch.db29024dbc11@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev> <487838.patch.db29024dbc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#discussion_r3410321749
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitea/default.nix b/pkgs/build-support/fetchgitea/default.nix
> @@ -3,7 +3,20 @@
> [...]
> +  {
> +    domain,
> +    functionName ? "fetchFromGitea",
> +    ...
> +  }@args:
>  
> -  fetchFromGitHub ((removeAttrs args [ "domain" ]) // { githubBase = domain; })
> +  fetchFromGitHub (

Does Gitea explicitly support GitHub's [source code archive URLs](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-source-code-archives#source-code-archive-urls)?
