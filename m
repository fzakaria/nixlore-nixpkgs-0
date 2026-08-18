From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.wile: init at 0-unstable-2025-03-27
Date: Tue, 18 Aug 2026 01:26:31 +0000
Message-ID: <552974.rc3800224929@nixpkgs.nixlore.dev>
In-Reply-To: <552974.patch.015a79dd3bce@nixpkgs.nixlore.dev>
References: <552974@nixpkgs.nixlore.dev> <552974.patch.015a79dd3bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552974#discussion_r3800224929
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +melpaBuild {
> +  pname = "wile";
> +  version = "0-unstable-2025-03-27";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "rahguzar";
> +    repo = "wile";

This repo also contains a `bile.el` file.

Files of one package should share the same prefix.  So a package `wile` should not contain a file `bile.el`.

You can exclude that `bile.el` file using the `files` argument to `melpaBuild` ([doc][1]).

Alternatively, you can just delete `bile.el` in `postPatch`:

```
  postPatch = ''
    rm -v bile.el
  '';
```

[1]: https://github.com/melpa/melpa#recipe-format
