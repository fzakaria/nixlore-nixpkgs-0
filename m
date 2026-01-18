From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: enable tests
Date: Sun, 18 Jan 2026 14:19:35 +0000
Message-ID: <481317.rc2702456883@nixpkgs.nixlore.dev>
In-Reply-To: <481317.patch.3e50c1650861@nixpkgs.nixlore.dev>
References: <481317@nixpkgs.nixlore.dev> <481317.patch.3e50c1650861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481317#discussion_r2702456883
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
> @@ -22,7 +23,13 @@ buildGoModule rec {
> [...]
> -  doCheck = false;
> +  # Tests require git
> +  nativeCheckInputs = [ git ];
> +
> +  # Tests require a valid home directory
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

You can use `writableTmpDirAsHomeHook` for this. Add it to `nativeCheckInputs`.
