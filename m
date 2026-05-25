From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Mon, 25 May 2026 22:09:06 +0000
Message-ID: <523016.c4537574497@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4537574497
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just merged, and broke all my containers... Rolling this back fixed them

You need `privateNetwork = true` to not do host networking, but there are many ways to assign IP addresses inside the container.

IE, my config examples are:
https://github.com/georgyo/nix-conf/blob/master/hosts/hydra/containers/shammas/default.nix#L20
https://github.com/georgyo/nix-conf/blob/master/hosts/hydra/containers/common.nix#L46

After this PR, they only get link local address and no actual addresses.
