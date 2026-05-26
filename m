From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Tue, 26 May 2026 01:20:50 +0000
Message-ID: <523016.c4538779062@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4538779062
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that just defining `networking.interfaces.eth0 = {};` causes the addresses to be blanked out entirely in network scripts....

I [fixed it](https://github.com/georgyo/nix-conf/commit/b0c84a237ba7e4174f5d72f8f821591419c31487) by adding `networking.interfaces = lib.mkForce {};`, which is a bit ugly and very brute force like.

But if anyone else is not using `container.<name>.localAddress` but does want to give the container IP address, this PR will break them.
