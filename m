From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.103.0 -> 1.104.1
Date: Tue, 29 Jul 2025 08:24:25 +0000
Message-ID: <429198.c3131246945@nixpkgs.nixlore.dev>
In-Reply-To: <429198@nixpkgs.nixlore.dev>
References: <429198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429198#issuecomment-3131246945
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what I did:
> 
> ```
> $ git remote add r-ryantm https://github.com/r-ryantm/nixpkgs.git
> $ git switch --create auto-update/n8n r-ryantm/auto-update/n8n
> $ NIXPKGS_ALLOW_UNFREE=1 nix-build -A n8n
> $ ./result/bin/n8n
> ```
> 
> The app looked fine. @gepbird please let me know if my procedure is fine or if I should exclusively use nixpkgs-review for this.

That's fine and very helpful, thanks for testing it! PRs opened by r-ryantm bot have already been checked with `nixpkgs-review`, you can click on `Rebuild report (if merged into master) (click to expand)` to check it.

For convenience I installed the `git-extras` package, which lets me do `git pr 429198` to check out this PR, then I'd do the usual `NIXPKGS_ALLOW_UNFREE=1 nix-build -A n8n`.

I'd say testing the package like you did brings 90% of the benefits, you made sure the `n8n` webpage still opens, perhaps logged and tested some basic features, usually you can catch most of the issues here.
If you want to go the extra mile for that 10%, you can test the NixOS module (this is what you enable with `services.n8n.enable`), but it's not as straightforward as testing the package, some options:
- make a VM with QEMU or other virtualization platforms, install NixOS on the VM, change the nixpkgs revision to this PR, configure `services.n8n`, build and switch to the modified config and test the n8n webpage
- since NixOS tests like https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/n8n.nix create a VM, you can make some modifications to it to run manually rather than automatically, change some `services.n8n` config and test the webpage
- change the nixpkgs revision on your main machine and test the changes that way (this may be the simplest but can be slightly risky: if a service updates their database version in a newer nixpkgs revision, you won't be able to use that service when you change back to your previous nixpkgs revision, or even corrupt the database, compared to other distros it's still safer to upgrade then downgrade)

Let me know if you're interested in some of those options or have questions, it's also totally fine if you only test the package :)

When you think this PR is good for merging you can comment `@NixOS/nixpkgs-merge-bot merge` to merge it. Also, after adding yourself to the `maintaner-list.nix` in https://github.com/NixOS/nixpkgs/pull/425104, you should have got an invitation to the GitHub organization, which gives some permissions that can be later useful.
