From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: retain gcroots while qemu is running
Date: Sun, 25 Oct 2026 14:08:11 +0000
Message-ID: <440579.c6398661660@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579#issuecomment-6398661660
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 

> nitpick: Have you considered an alternative where the script initialize its own temproots and destroy after the end of the script? There's semi public APIs for this sort of work. An environment variable works equally (only for Lix).

I did not until you asked. :)

I would need to start `nix-store --serve --write`, then negotiate the roots over binary protocol and keep `serve` alive while qemu is running. (Some of the complexity can probably be avoided if we were to build it on top of libnix.) I guess it could work, but it's not a tiny change. (On the bright side, it would work with current nixcpp on Darwin.)

There's also a slight risk that `nix-store --serve` will die while qemu is running, which will unlock its hot roots for gc.

(Let me know if there's a simpler way.)

I can take a look if we agree on the direction though, sounds like a fun project. (Perhaps we should have both approaches implemented?)
