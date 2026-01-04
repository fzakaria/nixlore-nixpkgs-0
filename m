From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: 2.44.0 -> 2.46.0
Date: Sun, 04 Jan 2026 19:17:17 +0000
Message-ID: <476774.c3708350133@nixpkgs.nixlore.dev>
In-Reply-To: <476774@nixpkgs.nixlore.dev>
References: <476774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476774#issuecomment-3708350133
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right... I've done some research. And this is caused by https://github.com/NixOS/nixpkgs/pull/459254 which changes the way `vendorHash` is computed. This would simply means I won't be able to simply pull `package.nix` into my NixOS 25.11 machine anymore, however:

1.) That PR removes `composerNoPlugins = false` and commented an essential step in `postInstall`, which breaks Kimai royally.
2.) Even if those are restored, it turns out that the PR also breaks `composerNoPlugins = false`. Fortunately there's a PR which fixes this (https://github.com/NixOS/nixpkgs/pull/475201).

So that means I'll have to wait for #475201 to be merged, after which I can restore what was removed in 1.) and then bump version.

Sigh...
