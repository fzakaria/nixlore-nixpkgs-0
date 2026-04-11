From: "toXel" <toXel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Sat, 11 Apr 2026 11:48:02 +0000
Message-ID: <508039.c4229366923@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4229366923
X-GitHub-Login: toXel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work :) the changes LGTM. Unfortunately I can't test the hardware stuff as I don't have any Blackmagic devices.
But I tested all the tools that are now wrapped.

The BRAW player crashes immediately after launch on my Gnome Wayland system. This is the only message in the terminal:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```
I guess it has something to do with my machine...

Another thing I noticed: The DaVinci Remote Monitor tool is only included in the Studio variant. When I run it from the standard variant, I get the following result:
```
/nix/store/j24fdwmg0xjdnnbvazcmh6hybbwsrvv2-davinci-wrapper: line 5: /nix/store/s22xvv8iwfng5jq6l4mvzqh9p8k57wb0-davinci-resolve-20.3.2/bin/DaVinci Remote Monitor: No such file or directory
```
I think the wrapper and desktop entry for it should be excluded in the standard variant.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508039`
Commit: `3753ed82f6ccac0d9dd3642b5d0279f1f7e4f518`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- davinci-resolve
- davinci-resolve-studio
