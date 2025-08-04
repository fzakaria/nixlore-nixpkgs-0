From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 17:35:38 +0000
Message-ID: <428972.c3151771819@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151771819
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> x = lib.filter ({ value, ... }: value ? display-manager) options.systemd.services.definitionsWithLocations

nix-repl> builtins.head x
{
  file = "/nix/store/r58hsvcd40r6mzhxs2zhsdg7ykl91bvm-source/nixos-modules/seat.nix";
  value = { ... };
}

nix-repl> (builtins.head x).value
{
  cups = { ... };
  display-manager = { ... };
  hostapd = { ... };
  nix-daemon = { ... };
  postgresql = { ... };
}

nix-repl> (builtins.head x).value.display-manager
{ enable = false; }
```

And `orca` itself seems to be defaulting because of some other thing…

PS: Setting `services.orca.enable = false`, results in the right `systemd.targets.getty.wants`, without defining `systemd.services.display-manager`.
