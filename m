From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Type Error
Date: Tue, 21 Oct 2025 21:10:01 +0000
Message-ID: <454334.c3429564162@nixpkgs.nixlore.dev>
In-Reply-To: <454334@nixpkgs.nixlore.dev>
References: <454334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454334#issuecomment-3429564162
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduce:
```nix
(lib.nixosSystem {
  modules = [
    {
      nixpkgs.hostPlatform = "x86_64-linux";
      networking.wireguard.interfaces."wg0".fwMark = "0x6e6978";
      networking.wireguard.useNetworkd = true;
    }
  ];
}).config.systemd.network.netdevs."40-wg0".wireguardConfig;
```
