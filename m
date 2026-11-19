From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Thu, 19 Nov 2026 06:41:02 +0000
Message-ID: <553656.c7001850196@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#issuecomment-7001850196
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the impl; my sense is that this has one use in-tree, and it didn't justify the complexity, and the impl was unsafe... so I ended up at "mmmmm maybe not" 🙂

:+1: 

> I'd appreciate in an updated PR an example from out of tree that demonstrates what you're accomplishing.

Here is an out-of-tree example:

https://git.jakstys.lt/lt-maps/tree/3bfd651f11afe2601fdaf0ced02d6b40002d4b27/nix/package.nix#L340-L348

Artifacts are listed here: https://maps.jakstys.lt/_/

> I think a PR which is adaptive -- in other words, doesn't compress what doesn't need compressing, but keeps the same file format no matter what -- would be the most ideal.

`doesn't compress what doesn't need compressing` -- concretely, are you suggesting these defaults?

1. defaults to `extraFindOperands = "-size +256c"`
2. removes sidecars that are bigger when compressed

`keeps the same file format` -- can you elaborate on this part?

Filenames in shell context with this change is more difficult than I originally thought, I am still not happy with what I have so far -- hopefully will have an updated version tonight.
