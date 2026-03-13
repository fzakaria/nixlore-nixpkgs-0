From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 13 Mar 2026 03:26:53 +0000
Message-ID: <478109.rc2928813119@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2928813119
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -51,13 +47,6 @@ let
>          key = "nodes";
>          _module.args.nodes = config.nodesCompat;

this needs for `containers` to be passed as well to be accessible in their configuration.
the bittorrent test currently shows such params to the machines' nixos configurations. so far these ended up unused there though, which seems to be why this problem did not manifest in the tests implemented so far.

[such a change](https://github.com/applicative-systems/nixpkgs/commit/cb6b190f481642cb6d56908d0f5e01d2e3c39c71) helped me [get the mastodon tests to work](https://github.com/applicative-systems/nixpkgs/compare/nixos-test-containers...KiaraGrouwstra:nixpkgs:runuser-wrappers) in nspawn containers.
