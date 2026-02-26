From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: fix eval error with default values
Date: Thu, 26 Feb 2026 09:59:03 +0000
Message-ID: <494127.c3965497859@nixpkgs.nixlore.dev>
In-Reply-To: <494127@nixpkgs.nixlore.dev>
References: <494127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494127#issuecomment-3965497859
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * When running `nixpkgs-review pr --package nixosTests.n8n 494127`, I'm getting:
> 
> 
> ```
> --------- Report for 'x86_64-linux' ---------
> 1 package marked as broken and skipped:
> nixosTests.n8n
> ```
> 
> Do you need to have something special configured on your host to run tests that way?

I have `sessionVariables.NIXPKGS_ALLOW_UNFREE = 1` set in home-manager, without it you can do `NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr --package nixosTests.n8n 494127`.
If I remember correctly I had to pass `--impure` in the past so it can pick up environment variables but doesn't seem to be required now, in case the previous doesn't work for you try `NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr --package nixosTests.n8n --build-args='--impure' 494127`

>     * Aren't all maintainers pinged on issues on the packages they maintain?

This should be the case, but it's not automatic unfortunately. The author forgot to ping us and I randomly found it when searching for another n8n PR.
@niccogc when creating issues for modules, please ping the maintainers. You can [search for the module and click on an option](https://search.nixos.org/options?channel=unstable&query=n8n&show=services.n8n.enable) where you find a [Declared in link](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/n8n.nix) and you can search for `maintainers` and tag all the people. For packages it's more user friendly, for example [searching for the n8n package](https://search.nixos.org/packages?channel=unstable&query=n8n&show=n8n) shows the maintainers' GitHub links.
