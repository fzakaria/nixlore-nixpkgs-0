From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Sat, 31 Jan 2026 16:58:26 +0000
Message-ID: <485489.c3828834575@nixpkgs.nixlore.dev>
In-Reply-To: <485489@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#issuecomment-3828834575
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not happy having to target staging with this - is there a way to see which package is causing the mass rebuild? I'd merge that one separately.

Probably there's a better way but this is what I found:

Get eval comparison artifact from the runner logs: https://github.com/NixOS/nixpkgs/actions/runs/21534115867/job/62056423935?pr=485489.
Extract, check `changed-paths.json` and pick a package you didn't modify, for example `_90secondportraits`.
Evaluate the package before this PR and on this PR:
```bash
nixpkgs ❯ git co 72cd53c92f69e7c14297735c6ff8d2bf8e5aa4e4~36 >/dev/null; nix eval -f . _90secondportraits
«derivation /nix/store/1gsb344qmyc971v17abl2d2rir9xg70g-90secondportraits-1.01b.drv»

nixpkgs ❯ git co 72cd53c92f69e7c14297735c6ff8d2bf8e5aa4e4 >/dev/null; nix eval -f . _90secondportraits
«derivation /nix/store/fc6icv2g8nl7di0gc3fy7mf3sagvcbsb-90secondportraits-1.01b.drv»
```

Then either:
- git bisect your PR, find the first commit that changes the evaluated derivation's store path
- use `nix-diff`: `nix-diff /nix/store/1gsb344qmyc971v17abl2d2rir9xg70g-90secondportraits-1.01b.drv /nix/store/fc6icv2g8nl7di0gc3fy7mf3sagvcbsb-90secondportraits-1.01b.drv`

I used the second method, a big rebuild was caused by `ffado`, because `pipewire` depends on it.
