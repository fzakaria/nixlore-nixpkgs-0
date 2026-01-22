From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: don't define `passthru.updateScript`
Date: Thu, 22 Jan 2026 19:57:49 +0000
Message-ID: <482782.c3786408372@nixpkgs.nixlore.dev>
In-Reply-To: <482782@nixpkgs.nixlore.dev>
References: <482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482782#issuecomment-3786408372
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the bot started to look into packages without `updateScript`, we should report that `vimPlugins` should be excluded. 

I don't remember it ever being limited to those than expose `updateScript`. People just need to define it for the maintainer scripts and if they can't be updated through the automated bot method. I believe there is an annotation in code we can use to exclude a file. 

https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq

> 
> Disabling package updates
> 
> Updates can be disabled by adding a comment to the package:
> 
> # nixpkgs-update: no auto update
> 
> [Example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/f2294037ad2b1345c5d9c2df0e81bdb00eab21f3/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix#L7)
> Skiplist
> 
> We maintain a [Skiplist](https://github.com/nix-community/nixpkgs-update/blob/main/src/Skiplist.hs) of different things not to update. It is possible your package is triggering one of the skip criteria.
> 
> Python updates are skipped if they cause more than 100 rebuilds.
