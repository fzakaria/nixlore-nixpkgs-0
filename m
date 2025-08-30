From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vimPlugins: remove `buildVimPlugin` from overrides.nix
Date: Sat, 30 Aug 2025 19:47:40 +0000
Message-ID: <438708.c3239506534@nixpkgs.nixlore.dev>
In-Reply-To: <438708@nixpkgs.nixlore.dev>
References: <438708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438708#issuecomment-3239506534
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We want `overrides.nix` to be strictly overrides and not new plugin definitions.

My mind immediately jumps to "how can we enforce that via CI"; cc @NixOS/nixpkgs-ci

Although, I'm wary of a solution that costs too much dev time being designed and implemented, for too little devex gain when it's done.

It may also be possible to check that `overrides.nix` is exclusively overrides during eval. This may have a performance hit, but that's probably not important considering `vimPlugins` is almost exclusively leaf-packages.
