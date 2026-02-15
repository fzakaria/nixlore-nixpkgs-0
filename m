From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Sun, 15 Feb 2026 17:51:37 +0000
Message-ID: <428084.c3904908631@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3904908631
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One module that could probably be easily converted to modular services is the Authelia module. I’m basing that off the fact that it is already equipped to handle multiple instances

if it generates multiple systemd services, i wonder how a modular service's `argv` and options would then turn out: so far the modular service abstraction seems closer to the level of a distinct service, than to options generating multiple services.

~~edit: such multiple instantiations of a service maybe contracts could help out on.~~

the base case of doing multiple instantiations from separate configuration is covered in the [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ghostunnel-modular.nix).

edit: we can indeed handle these, see #506645.
