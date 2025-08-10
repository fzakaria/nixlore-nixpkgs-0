From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuigreet: Unrecognized option config
Date: Sun, 10 Aug 2025 23:07:52 +0000
Message-ID: <432629.c3172954356@nixpkgs.nixlore.dev>
In-Reply-To: <432629@nixpkgs.nixlore.dev>
References: <432629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432629#issuecomment-3172954356
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was the problem. `package` options are to _replace_ the main package itself, in this case — Greetd. Tuigreet isn't a replacement for Greetd, it's an auxiliary program.

`services.greetd.package` is supposed to only have modifications of Greetd or (by default) the original Greetd derivation, not auxiliary programs
