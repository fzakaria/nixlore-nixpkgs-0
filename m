From: "Sebagabones" <Sebagabones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell: No modes
Date: Wed, 21 Jan 2026 03:51:22 +0000
Message-ID: <476684.c3776006397@nixpkgs.nixlore.dev>
In-Reply-To: <476684@nixpkgs.nixlore.dev>
References: <476684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476684#issuecomment-3776006397
X-GitHub-Login: Sebagabones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: After unrolling the configuration to
> 
> ```
> pkgs.aspell
> pkgs.aspellDicts.de
> pkgs.aspellDicts.en
> pkgs.aspellDicts.en-computers
> pkgs.aspellDicts.fr
> pkgs.aspellDicts.mi
> pkgs.aspellDicts.nb
> ```
> 
> it works. So it looks like `aspellWithDicts` is broken in some way.

I also had this issue, thanks for this fix :) 

For any emacs users using `aspellWithDicts` (as recommended by the wiki), you will probably need to set the environment variable   `ASPELL_CONF` like the following:

`ASPELL_CONF="data-dir ${HOME}/.nix-profile/lib/aspell"` (from [here](https://emacs.stackexchange.com/a/55460)) - although I did not seem to need to set this for my shell (and so emacs starting from my shell worked fine), but I needed to add the following elisp in my configuration (before `ispell` was called) for launching emacs from outside my shell to work. 
 ``` elisp
 (setenv "ASPELL_CONF" (concat "data-dir " (concat (getenv "HOME") "/.local/state/nix/profiles/home-manager/home-path/lib/aspell")))
```
