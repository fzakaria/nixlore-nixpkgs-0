From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 14:59:49 +0000
Message-ID: <517324.rc3267320400@nixpkgs.nixlore.dev>
In-Reply-To: <517324.rc3263405874@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.rc3263405874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3267320400
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix

nah, this also works as drab's suggestion:
```console
$ nix repl -f .
Nix 2.34.7
Type :? for help.
Loading installable ''...
Added 24856 variables.
AAAAAASomeThingsFailToEvaluate, CuboCore, Fabric, OVMF, OVMF-cloud-hypervisor, OVMFFull, R, SDL, SDL2, SDL2_Pango, SDL2_gfx, SDL2_image, SDL2_mixer, SDL2_net, SDL2_sound, SDL2_ttf, SDL_Pango, SDL_audiolib, SDL_compat, SDL_gfx
... and 24836 more; view with :ll
nix-repl> (nixos {}).config.programs.command-not-found
{
  dbPath = /home/acid/.local/src/nixpkgs/programs.sqlite;
  enable = false;
}


$ touch programs.sqlite

$ nix repl -f .
Nix 2.34.7
Type :? for help.
Loading installable ''...
Added 24856 variables.
AAAAAASomeThingsFailToEvaluate, CuboCore, Fabric, OVMF, OVMF-cloud-hypervisor, OVMFFull, R, SDL, SDL2, SDL2_Pango, SDL2_gfx, SDL2_image, SDL2_mixer, SDL2_net, SDL2_sound, SDL2_ttf, SDL_Pango, SDL_audiolib, SDL_compat, SDL_gfx
... and 24836 more; view with :ll
nix-repl> (nixos {}).config.programs.command-not-found
{
  dbPath = /home/acid/.local/src/nixpkgs/programs.sqlite;
  enable = true;
}
```


> this is starting to go beyond the purpose of the PR, which was just to fix a behavioral change/regression caused by someone else's recent changes to the `command-not-found` module. You are proposing changes in lines that I did not touch

They suggested literally the same thing you did, just placed differently.

> If I can figure out how, I'll probably also try to rebase this against `nixos-unstable` instead of `master` since this is starting to get annoying to pull into my config

just evaluate `pkgs.nixos {}` (empty set for all-defaults) in your clone of Nixpkgs before and after touching `programs.sqlite`. as you can see, it works in the example above

> I'm not sure how much noise that may generate for people on this thread and apologies in advance.

you have nothing to apologize

> Making commits against `master` was my mistake when I thought it wouldn't take long to get this sort of PR merged. As it's my first-time contribution I really didn't realize how much of a slog this would be.

not a blocker, but a useful lesson nonetheless. your local `master` is there only for pulling from `origin/master`

> Tbf, there are 11,000 other PRs at this time, so I understand this not being a priority for any person with merge access.

unrelated, most of them are merged, and given how much attention this one got, it'll be merged soon

> Sorry if I'm doing anything weird

don't apologize(2), there's literally zero mistakes

> I am not professionally trained in comp-sci (technical training only in using programming languages to achieve tasks - i.e. data analysis, modeling, etc) so I'm sure I'll make some mistakes.

unrelated, a compsci degree is hell of an overkill for a simple change like yours
