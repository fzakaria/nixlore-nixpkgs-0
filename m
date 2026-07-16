From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.twitch-chat: 0-unstable-2026-06-13 -> 0-unstable-2026-07-02
Date: Thu, 16 Jul 2026 02:34:01 +0000
Message-ID: <540532.c4987596209@nixpkgs.nixlore.dev>
In-Reply-To: <540532@nixpkgs.nixlore.dev>
References: <540532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540532#issuecomment-4987596209
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think it's our own mpv packaging that's questionable, and i think we could fix it too.

`pkgs/by-name/mp/mpv/package.nix` has maintainers as fpletz, SchweGELBin, uninsane and is picked up by the `by-name` importer. meanwhile the scripts are a manual callPackage (which lacks the directory-level import restrictions that allow by-name subtrees to be "safely" delegated, IIUC).

```
pkgs/top-level/all-packages.nix
9111:  mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
```

i think we might want to extract `scripts.nix` out from that directory; let them live under `pkgs/by-name/mp/mpvScripts/` in whatever way by-name expects. maybe add `meta.teams = [ mpv ];` to them all if we want _both_ script maintainers and `mpv` maintainers to have merge permissions. i'll take a look at how other plugin systems (neovim? tree-sitter?) deal with when i have some extra time.
