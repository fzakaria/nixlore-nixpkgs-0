From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Sun, 09 Nov 2025 14:56:42 +0000
Message-ID: <443832.c3508429256@nixpkgs.nixlore.dev>
In-Reply-To: <443832@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#issuecomment-3508429256
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this made sense as a global change. From what I can see, this broke most packages it touched because `fetchNpmDeps` also fails if `package-lock.json` doesn't exist. (When testing, make sure to also rebuild `<package>.npmDeps` as it's still cached in most cases.)

Hydra already caught one instance of this issue: https://hydra.nixos.org/build/312774851/nixlog/5

And I'm also not sure it's great that we now have to sync the (fairly rare) `npm-shrinkwrap.json` edge case across all npm tooling in nixpkgs.

I see at least two possible courses of action here to fix the breakages:

1. Revert this change and maybe document how to manually deal with `npm-shrinkwrap.json`.
2. Keep it, handle the edge case wherever it needs to be handled (maybe other fetchers, package managers, etc. should handle this, too?) and probably also document where necessary that `npm-shrinkwrap.json` is handled implicity.

I don't know enough about the npm ecosystem in nixpkgs to take care of all of 2., so I'd like to hear your opinion on this first. :)

Relevant to ZHF: #457852
