From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Fri, 15 Aug 2025 23:41:13 +0000
Message-ID: <434081.rc2280030954@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280030954
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "radicle-tui";
> +  version = "0.6.0";
> +
> +  src = fetchgit {
> +    url = "https://seed.radicle.xyz/z39mP9rQAaGmERfUMPULfPUi473tY.git";
> +    rev = "refs/namespaces/z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM/refs/tags/${finalAttrs.version}";
> +    hash = "sha256-11114ECqOJ9wnYxCbEFHXo3PlhbPdeOnF+Pf1MzX25c=";

```suggestion
    rev = "refs/namespaces/z6MkswQE8gwZw924amKatxnNCXA55BMupMmRg7LvJuim2C1V/refs/tags/${finalAttrs.version}";
    hash = "sha256-rz9l9GtycqZoROUI6Hn0Fv5Br0YCIrcHlEWLMP4hasQ=";
```

Simply used `git ls-remote | grep refs/tags/` to get a list of all tags. This probably needs to be kept up-to-date though in case a future version is published by a different delegate.
