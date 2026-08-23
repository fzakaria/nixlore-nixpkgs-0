From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sun, 23 Aug 2026 10:48:29 +0000
Message-ID: <554625.c5385603295@nixpkgs.nixlore.dev>
In-Reply-To: <554625@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#issuecomment-5385603295
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, unrelated to this. There seems to be no way to define this in nix:
> [socksproxy]
> outproxy = 127.0.0.1
> outproxy.enabled = true
> https://docs.i2pd.website/en/latest/user-guide/configuration/#socks-proxy

There is. If i2pd sees options as raw strings, just give it raw strings :)

```nix
socksproxy = {
  outproxy = "127.0.0.1";
  "outproxy.enabled" = true;
};
```
