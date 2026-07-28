From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix spike of packet loss during wireguard refresh
Date: Tue, 28 Jul 2026 02:38:12 +0000
Message-ID: <546195.c5099301199@nixpkgs.nixlore.dev>
In-Reply-To: <546195@nixpkgs.nixlore.dev>
References: <546195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546195#issuecomment-5099301199
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two Wireguard backends:

- `wireguard.nix`, which is the scripted backend using `wg-tools`
- `wireguard-networkd.nix`, which is the networkd backend

Could you confirm which backend you are using? If you explicitly set `networking.wireguard.useNetworkd = true` or defaulting it with `networking.useNetworkd = true`, then you are using the networkd backend. Otherwise, you are using the scripted backend.

In the networkd backend, the idea is to rely purely on systemd-networkd to manage the Wireguard interface. Introducing `wg-tools` somewhat defeats the point of it.

In theory, `networkctl reload` is supposed to be safe and non-disruptive. In practice, I can reproduce packet loss on a refresh cycle, although I'm only seeing blips of ~40ms even on anemic hardware. I saw from https://github.com/systemd/systemd/issues/25547#issuecomment-2543774202 that `networkctl reload` removes and recreates the Wireguard peer rather than updating it, which could be responsible for the packet loss. I suggest that you submit an upstream issue to systemd, since having a clean refresh mechanism in networkd would be nice anyway.

For NixOS, I think it's preferable to keep the networkd backend pure, since it does support dynamic refresh even if it's not as smooth. To address the issue in your own config, you can set `networking.wireguard.useNetworkd = false`. That will use the scripted backend powered by `wg-tools`, which works even if you have set `networking.useNetworkd = true`.
