From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.JSONPP: fix cross compilation
Date: Mon, 07 Dec 2026 21:51:17 +0000
Message-ID: <598439.c7497252553@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439#issuecomment-7497252553
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

In practice I think this is better solved by setting `JSONPP = null` in the `config.allowAliases` part of `perl-packages.nix`, since `JSON::PP` is shipped as a part of perl itself.

That should solve the cross build problem (by not actually needing to build it, and instead use the core module shipped version).

Would that be possible?
