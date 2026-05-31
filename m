From: "Virtlink" <Virtlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/netbird: Default Netbird connection remains even when specifying your own clients
Date: Sun, 31 May 2026 23:01:30 +0000
Message-ID: <523384.c4588491153@nixpkgs.nixlore.dev>
In-Reply-To: <523384@nixpkgs.nixlore.dev>
References: <523384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523384#issuecomment-4588491153
X-GitHub-Login: Virtlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `services.netbird.enable` [is equivalent to](https://search.nixos.org/options?channel=26.05&query=netbird.enable#show=option%253Aservices.netbird.enable):

```nix
services.netbird.clients.default = {
  port = 51820;
  name = "netbird";
  interface = "wt0";
  hardened = false;
};
```

So to solve this, just don't set `services.netbird.enable = true`.
