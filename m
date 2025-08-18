From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:43:17 +0000
Message-ID: <433873.c3194921367@nixpkgs.nixlore.dev>
In-Reply-To: <433873@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#issuecomment-3194921367
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @acid-bong So should I make a single package (zero-cache) that includes litestream. Or two packages? I ask because litestream is a [fork](https://github.com/rocicorp/litestream) of the original one, and I feel like packaging it wouldn't make sense.

Litestream doesn't seem to actually be used anywhere, so you can just drop it entirely. `zero-cache` itself should be added to a `package.nix` file under `pkgs/by-name/ze/zero-cache/package.nix`. You can then call it in the module using `pkgs.zero-cache`.

> Do you have any idea what I'm doing wrong, or maybe know anyone I could reach out to for assistance?

That error seems to be from the NPM dependency fetcher, but this isn't using the NPM builder. You may need to package the JavaScript parts of `zero-cache` using the `buildNpmPackage` builder.
