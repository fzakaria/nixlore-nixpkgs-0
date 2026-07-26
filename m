From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 26 Jul 2026 17:26:35 +0000
Message-ID: <545903.rc3653028448@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3653028448
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -914,27 +914,37 @@ stdenv.mkDerivation {
> [...]
> +  extraArgs = [
> +    "--version-regex"
> +    "release-(.*)"
> +  ];
> +}
> +```
> +
> +In case the package is too complex for `nix-update` to handle automatically, you can set `passthru.updateScript` attribute to one of the following:

```diff
- The `passthru.updateScript` attribute can contain one of the following:
+ In case the package is too complex for `nix-update` to handle automatically, you can set `passthru.updateScript` attribute to one of the following:
```

I am strongly against this diff, which _encourages_ the usage `nix-update` over other updaters, such as in-tree ones like `unstableGitUpdater` and `gitUpdater`.

I do not think we should give `nix-update` such a privilege over other updaters, especially since in-tree updaters are [gaining][1] the ability to update hash of vendored deps, which makes in-tree updaters and `nix-update` feature-parity _when used as `passthru.updateScript`_.

[1]: https://github.com/NixOS/nixpkgs/pull/544413

(BTW, I am already not happy with mentioning _only_ `nix-update` without other updaters such as the in-tree ones in this doc.  `nix-update` in the doc before #502056 can be seen as just an example, so I am OK with that.  Please do not privilege nix-update more.)
