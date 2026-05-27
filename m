From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: Add runtime dependencies
Date: Wed, 27 May 2026 12:16:33 +0000
Message-ID: <524707.c4554391196@nixpkgs.nixlore.dev>
In-Reply-To: <524707@nixpkgs.nixlore.dev>
References: <524707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524707#issuecomment-4554391196
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is by design, you are expected to bring the desired binaries yourself. We cannot support every ecosystem out of the box.

That's what I suspected. Thanks for the confirmation.

> If you're using the NixOS module, [services.renovate.runtimePackages](https://search.nixos.org/options?channel=26.05&query=services.renovate#show=option%253Aservices.renovate.runtimePackages) exists for that.

I am not :disappointed:
It's a bit of a shame that we can't produce a self-contained program able to run `renovate`...
Drawing inspiration from other packages in `nixpkgs` (_e.g._ `steam`), it seems that an approach could be to make a `<package>-unwrapped` and a `<package>`, where the latter would take an `extraPkgs` in parameters, allowing for callers to declare extra runtime dependencies they would need.

What would you think of this?
