From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Mon, 22 Sep 2025 16:00:52 +0000
Message-ID: <437920.c3319908112@nixpkgs.nixlore.dev>
In-Reply-To: <437920@nixpkgs.nixlore.dev>
References: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920#issuecomment-3319908112
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbdd0121 It allows me to remove:

``` nix
extraForwardRules = ''
    iifname "virbr0" accept
    oifname "virbr0" ct state established,related accept
'';
```

I still need:

``` nix
trustedInterfaces = [
    "virbr0"
];
```
in order for DHCP to init the interface.

So I now have:

``` nix
        firewall = {
            trustedInterfaces = [
                "virbr0"
            ];
        };

        nat = {
            enable = true;
            internalInterfaces = ["virbr0"];
        };
```
Which I think is much cleaner.

Do you guys think it's a good idea to just add the nat and trusted interface to the default nix files so others don't have to add it like me? Or will this introduce more error or worse security?
