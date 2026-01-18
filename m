From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] at-spi2-core: 2.58.2 -> 2.58.3
Date: Sun, 18 Jan 2026 14:33:08 +0000
Message-ID: <481300.c3765357827@nixpkgs.nixlore.dev>
In-Reply-To: <481300@nixpkgs.nixlore.dev>
References: <481300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481300#issuecomment-3765357827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. For minor releases, we typically split packages that can go to master (rygel only, here) into a separate PR so that it can land faster.

Also xdg-user-dirs-gtk is already updated in https://github.com/NixOS/nixpkgs/pull/476719 and libadwaita in https://github.com/NixOS/nixpkgs/pull/477100 (both still in staging).

Also, if you use the GNOME update script in commit mode, it will insert changes link into the commit message:

```
nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: builtins.any (team: team.shortName or "" == "GNOME") pkg.meta.teams or [])' --argstr order reverse-topological --argstr commit true --argstr keep-going true
```
