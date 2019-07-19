From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liv.trivial.version: don't make it available as lib.version
Date: Fri, 19 Jul 2019 16:14:24 +0000
Message-ID: <64693.c513288059@nixpkgs.nixlore.dev>
In-Reply-To: <64693@nixpkgs.nixlore.dev>
References: <64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64693#issuecomment-513288059
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't lib.version somewhat of an antipattern itself? What are valid usecases?

maybe not valid but fwiw I use it in out-of-tree derivations and overlays as a way of determining which hash to use for things like buildRustPackage's `cargoSha256` and buildGoModule's `modSha256` because I don't want to be bothered with maintaining separate branches. I also use it as a way of marking packages as broken that don't have the `meta.broken` and `platforms` attributes set correctly in the stable channel but that's just laziness and maybe I should be submitting PRs to set it for the affected packages, or push for some changes to get backported...

> In that case you also want to drop the builtins.trace deprecation warning from lib.nixpkgsVersion.

Worth noting that anything using the version to target multiple nixpkgs channels will want to use `lib.trivial.version` instead unless the warning is also removed from the stable channel, though I suppose `(lib.version or lib.nixpkgsVersion)` works too.

Side note: it's silly but one option that avoids the rename might be to simply include an assertion in mkDerivation or ofborg that version should never equate to the nixpkgs version so the mistake is caught at eval time, though I think `nixpkgsVersion` is more clear as a name anyway so...
