From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Wed, 07 Jan 2026 17:52:02 +0000
Message-ID: <477666.rc2669505452@nixpkgs.nixlore.dev>
In-Reply-To: <477666.rc2669410862@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev> <477666.rc2669410862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#discussion_r2669505452
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1764,14 +1764,6 @@ let
> [...]
>  
> -          ws-butler = super.ws-butler.overrideAttrs (old: {
> -            # work around https://github.com/NixOS/nixpkgs/issues/436534
> -            src = pkgs.fetchFromSavannah {
> -              repo = "emacs/nongnu";
> -              inherit (old.src) rev outputHash outputHashAlgo;
> -            };
> -          });

It turns out that removing this `overrideAttrs` **and** updating [its url][1] to the new one `https://https.git.savannah.gnu.org/git/elpa/nongnu.git` fixes it.  So we should update the url in upstream `melpa/melpa`and the change will reaches Nixpkgs after the next elisp bump.  Before that, we can optionally add the following override to update url locally in Nixpkgs.  Could you do those two PRs?

```
          ws-butler = super.ws-butler.overrideAttrs (old: {
            # TODO remove this when not needed
            src = old.src.override {
              url = "https://https.git.savannah.gnu.org/git/elpa/nongnu.git";
            };
          });
```

[1]: https://github.com/melpa/melpa/blob/42813923054563851b6cadd0f04ffe9fff58be92/recipes/ws-butler#L2
