From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Mon, 18 May 2026 06:58:47 +0000
Message-ID: <428084.c4475178245@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4475178245
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy i don't think the ambition it to make it take _no_ work to make arbitrary services work on a given system - tho we can probably make it take _less_ work, such as thru the portable config files that you mentioned, for one (`lib/services/config-data.nix`'s `configData`).

so i think in a sense we're on the same page - i'm just saying that probably isn't the only possible win, without having to have reached perfection.

> if the priority is solving instancing and avoiding singletons [...] then it can be solved much more directly

right, people interested in that can work on that

> The most tractable approach I can imagine, which could also help address the user services issues you saw with Home Manager, is for services to come “without users”, needing to be wrapped in something that specifies user configuration or having an “object capability” for a user passed down into them from the surrounding OS configuration. Unfortunately, this would be a breaking change, because you could no longer get by with just a `process.argv` to run things as `root` – and it would also increase the amount of external glue required to adapt any given modular service to an OS configuration framework.

hm, i'm not completely following. in nixos, options added might use a default following prior functionality, to prevent such changes from breaking. are you saying that isn't viable here, or instead not desirable?
