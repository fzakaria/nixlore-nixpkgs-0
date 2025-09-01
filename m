From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix systemdLibs dependency
Date: Mon, 01 Sep 2025 09:22:39 +0000
Message-ID: <433641.c3241577140@nixpkgs.nixlore.dev>
In-Reply-To: <433641@nixpkgs.nixlore.dev>
References: <433641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433641#issuecomment-3241577140
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vog I tried to replace `systemd` with `systemdLibs` in `util-linux` and it looks like everything works.
> 
> The gain in size is significant:
> 
> ```
> ❯ nix path-info -Sh ./result-bin
> /nix/store/qx5wjl2d6bpy82vwkvv9hfm3nfbsm44r-util-linux-2.41.1-bin         88.1 MiB
> ❯ jj new master
> ❯ nix-build -A util-linux
> /nix/store/ad5skbqn01fbmgwd0b879zy5x5skgxj1-util-linux-2.41.1-bin
> ❯ nix path-info -Sh ./result-bin
> /nix/store/ad5skbqn01fbmgwd0b879zy5x5skgxj1-util-linux-2.41.1-bin        206.7 MiB
> ```
> 
> How to make sure doing such a thing won't break anything?

This is great!

Given that util-linux independent from systemd, and on many systems compiled completely without systemd support at all, I don't see any risk here if it compiles without any errors.

Also note that this is really mostly affecting people using nixpkgs as package manager, not users of NixOS - because NixOS, as OS, ships with a full systemd anyways.

As a general note, I have the impression that practically all "normal" packages (i.e. not Nix modules or similar) that depend on the "systemd" derivation do so simply because they didn't notice the "systemdLibs" derivation that they are actually supposed to have depended on.
