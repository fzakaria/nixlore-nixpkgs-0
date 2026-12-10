From: "SamB" <SamB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Thu, 10 Dec 2026 19:45:07 +0000
Message-ID: <101979.c7598301154@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-7598301154
X-GitHub-Login: SamB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > These flags can also be used as environment variables for testing or development purposes.
> 
> This suggest to me that by just adding `hardeningDisable = all` to your environment variables should also work. This way you can quickly debug a package without needing to modify a `default.nix`. And I can confirm that this indeed used to work before.

To me, this says something different: that programs (mostly scripts) running during a build or in a dev shell that was created from an `mkDerivation` call that recieved those flags will have corresponding environment variables that it can use to **check** the flag values, not to coherently override their effects.

But it's entirely possible _that_ this isn't even true anymore, now that [`__structuredAttrs`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs) is a thing. Its hard to tell on my phone...
