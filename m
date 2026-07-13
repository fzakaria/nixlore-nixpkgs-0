From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Mon, 13 Jul 2026 10:12:57 +0000
Message-ID: <540863.c4956857305@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4956857305
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713101257.2l4lEn9M8SRcsT8UbfwgC_3qVJFXfZI-YjDmDXnojVY@z>

> The issues I see with this pr is context switching and sync issues across the ecosystems

On top of that, we lose the ability to express compositions via `.services` that would have been portable.
Kind of like having to include different C headers in hello world just because you're using a different implementation of libc.
So now you'll need conditionals in perfectly portable code.
Wouldn't this severely impede usability?

> having nixos/finix stuff in `pkgs/` feels like a layer violation

What if they're systemd or finit stuff? Those are perfectly fine Nixpkgs packages, and nothing about them has to be heavily opinionated.
