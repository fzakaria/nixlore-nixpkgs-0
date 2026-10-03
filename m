From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paseo: fix runtime packaging
Date: Sat, 03 Oct 2026 22:22:59 +0000
Message-ID: <569937.r5403069336@nixpkgs.nixlore.dev>
In-Reply-To: <569937@nixpkgs.nixlore.dev>
References: <569937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569937#pullrequestreview-5403069336
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is the savings you think it is.

```
𑁱 du -sh $(nix build -f . paseo --print-out-paths)/lib/paseo/packages/server/node_modules/node-pty
143K	/nix/store/6711pa3rilx95h1760rgp2lpmjcsa5c7-paseo-0.10.3/lib/paseo/packages/server/node_modules/node-pty
```

The package you want to be cleaning up is the paseo-npm-deps package, which I see is 3GB. But what you submitted here has nothing to do with that.
