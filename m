From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Wed, 07 Jan 2026 17:32:04 +0000
Message-ID: <477666.rc2669410862@nixpkgs.nixlore.dev>
In-Reply-To: <477666.patch.efb7f2ae1422@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev> <477666.patch.efb7f2ae1422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#discussion_r2669410862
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

This won't work.  We need to fix it or use another workaround.

I have the following error to build `ws-butler`.

It works for you probably because you already have the `src` FOD in the nix store.  If that's true, try to add the `--rebuild` flag and you'll get the error.

```
nix build -f . emacs-pgtk.pkgs.ws-butler -L
these 2 derivations will be built:
  /nix/store/7h1cl12ipzf2ri6my2115cgk0yi6q351-nongnu-9ee5a76.drv
  /nix/store/jm5z0pn80zcnbnyc7x6lhhi2xfx7kbwp-emacs-ws-butler-20250310.205.drv
building '/nix/store/7h1cl12ipzf2ri6my2115cgk0yi6q351-nongnu-9ee5a76.drv'...
nongnu> structuredAttrs is enabled
nongnu> exporting https://git.savannah.gnu.org/git/emacs/nongnu.git (rev 9ee5a7657a22e836618813c2e2b64a548d27d2ff) into /nix/store/4cmfwrxnib7bpil5maqm6yk5hr6f6iqg-nongnu-9ee5a76
nongnu> Initialized empty Git repository in /nix/store/4cmfwrxnib7bpil5maqm6yk5hr6f6iqg-nongnu-9ee5a76/.git/
nongnu> error: Server does not allow request for unadvertised object 9ee5a7657a22e836618813c2e2b64a548d27d2ff
nongnu> ERROR: `git fetch' failed.
nongnu> This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
nongnu> remote: Counting objects: 569800, done.
nongnu> remote: Compressing objects: 100% (193314/193314), done.
nongnu> remote: Total 569800 (delta 371837), reused 566055 (delta 368737)
nongnu> Receiving objects: 100% (569800/569800), 413.47 MiB | 9.81 MiB/s, done.
nongnu> Resolving deltas: 100% (371837/371837), done.
nongnu> error: Could not read 2a59ce05bd0a86db1911f07adb942f10b8540614
nongnu> fatal: Failed to traverse parents of commit b1c16e50e93c662a12c49ac8f18b607656238361
nongnu> error: https://git.savannah.gnu.org/git/emacs/nongnu.git did not send all necessary objects
nongnu> Unable to checkout 9ee5a7657a22e836618813c2e2b64a548d27d2ff from https://git.savannah.gnu.org/git/emacs/nongnu.git.
```
