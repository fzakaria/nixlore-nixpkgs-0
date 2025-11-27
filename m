From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Some completions are broken since 4.2.0
Date: Thu, 27 Nov 2025 02:34:30 +0000
Message-ID: <462025.c3583980383@nixpkgs.nixlore.dev>
In-Reply-To: <462025@nixpkgs.nixlore.dev>
References: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025#issuecomment-3583980383
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that I found the root cause of this issue. I have detailed this in the home-manager issue about this: https://github.com/nix-community/home-manager/issues/8178#issuecomment-3583959618 This issue also affects NixOS so I'll share here as well. My whole explanation around home-manager in that other issue also applies to NixOS as both implement a very similar process for generating completions.

Long story short: `fish` v4.2.0 no longer looks at `share/fish/{...}` for built-in fish scripts. This was originally meant for functions but also affects completions. This means that `share/fish/completions` is no longer part of `fish_complete_path`. Completion for commands like `git` break because NixOS generates completions from man pages for all packages in `environment.systemPackages`. In the case of `git`, it generates a bad completion which doesn't actually complete much. In v4.1.2, `fish` loads the `git` completion from `share/fish/completions`. In v4.2.0, it loads it from the NixOS generated completions.

Looks like the completions that are built-into the `fish` binary are only used if none can be found in `fish_complete_path`. Since the bad generated completions are present, they're not used.

I believe that one long term solution for this is for `programs.fish` to be more selective with the programs it generates completions for. It could skip generating completions for commands that already have built-in completions.

Users can work around this issue by setting `programs.fish.generateCompletions = false;`. If you're using `programs.fish` in home-manager, you'll need to set that option in there as well.
