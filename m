From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: update link to download requireFile
Date: Wed, 13 May 2026 17:13:30 +0000
Message-ID: <519775.r4283884311@nixpkgs.nixlore.dev>
In-Reply-To: <519775@nixpkgs.nixlore.dev>
References: <519775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519775#pullrequestreview-4283884311
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The launcher is more of a freelancer-oriented solution of theirs. studios usually have automated workflows centered around the old installer.
Hopefully sidefx won't just drop it.

As for contents - true that there are some shfs contents, such as trained data, that currently is only available through the launcher, the complicated part is that launcher really wants to download all the stuff by itself, while this goes against nix's sandboxing during build

For sesinetd - you don't really need a user, or a systemd services running - you only need to run systemd with a specially bind-mounted dir so it finds licenses where it is hardcoded to look for them.
I myself just run it together with houdini when I need it, since I don't want a licensing service to run all the time.

Generally I work with a dedicated houdini flake that allows using any specific version of houdini https://github.com/permahorse/houdini-nix, you can check the sesinetd wrapping trick here: blob/master/sesinetd.nix

I think the scope of this package is just the houdini itself, while we could add another package that wraps sesinetd into a nice and not requiring superuser tool, and then on top of that a hardened systemd service can be added if needed.

Reviewed-by: permahorse <permahorse@users.noreply.github.com>
