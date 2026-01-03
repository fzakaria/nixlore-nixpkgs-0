From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sat, 03 Jan 2026 21:07:23 +0000
Message-ID: <464322.c3707357330@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3707357330
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m really happy that this problem is getting fixed. It has been causing me quite some headache during the last year, when I set up NixOS on the laptops of two of my children and nowhere got an answer to my question of how to set a user’s `umask`. Only yesterday I was lucky enough to finally find out that there’s this bug in NixOS that makes this virtually impossible.

Now I’m running NixOS on my own laptop as well and would really love to finally get this issue fixed. Therefore, could you maybe tell me how I can get this `pam_umask` module loaded with NixOS 25.11? I’ve thought about amending `rules.session` in `/etc/nixos/configuration.nix`, but I don’t see how I could sensibly do this, given that the original module list written in `nixos/modules/security/pam.nix` is mangled by `autoOrderRules`, whose implementation I don’t yet understand. Is it possible to place some additional configuration file in `/etc/pam.d`, or would this be deleted by `nixos-rebuild`? Is there another way to force loading of `pam_umask`?
