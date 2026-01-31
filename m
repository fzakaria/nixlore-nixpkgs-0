From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 11:49:54 +0000
Message-ID: <485596.c3828223940@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#issuecomment-3828223940
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah there might be better ways to implement this. Something else I tried first was to have something like this:
> 
> ```nix
> {
>   options.services.forgejo-runner = magicFunctionThatRecursivelyChangesMentionsToGiteaToForgejoInDescriptionAttributes options.services.gitea-actions-runner;
> }
> ```
> 
> but that turned out to be pretty complicated.


What about using a generic gitea base module that takes an "implementation" argument that is forgejo or gitea (this would contain the part that you have currently in `genAttrs`)?
We could put it in e.g. `nixos/modules/gitea-runners/generic.nix` or `nixos/modules/generic-gitea-runner.nix`.
And then create `nixos/modules/gitea-runners/{forgejo-runner,gitea-actions-runner}.nix` or `nixos/modules/{forgejo-runner,gitea-actions-runner}` that calls the generic file?
I've mostly seen this kind of pattern for packages and not modules, I'm not sure if adding an extra level of abstraction is worth it.
