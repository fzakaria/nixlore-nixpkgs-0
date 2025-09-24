From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak: cache unfriendly because output includes configuration file
Date: Wed, 24 Sep 2025 21:26:15 +0000
Message-ID: <445665.c3330769408@nixpkgs.nixlore.dev>
In-Reply-To: <445665@nixpkgs.nixlore.dev>
References: <445665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445665#issuecomment-3330769408
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build command changes only a few files:

```
Binary files /nix/store/ip2nasdn0m1g8viir5xp1jrg0kmvywjv-keycloak-26.3.4/lib/quarkus/generated-bytecode.jar and /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/lib/quarkus/generated-bytecode.jar differ
Binary files /nix/store/ip2nasdn0m1g8viir5xp1jrg0kmvywjv-keycloak-26.3.4/lib/quarkus/quarkus-application.dat and /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/lib/quarkus/quarkus-application.dat differ
Binary files /nix/store/ip2nasdn0m1g8viir5xp1jrg0kmvywjv-keycloak-26.3.4/lib/quarkus/transformed-bytecode.jar and /nix/store/qifg0f6jn1blfnvgdj242yz9wjn5k2bb-keycloak-26.3.4/lib/quarkus/transformed-bytecode.jar differ
```

And the size of the optimised JAR is only around 2.3MB:

```
$ du -hs /nix/store/ip2nasdn0m1g8viir5xp1jrg0kmvywjv-keycloak-26.3.4/lib/quarkus/                        
2.3M	/nix/store/ip2nasdn0m1g8viir5xp1jrg0kmvywjv-keycloak-26.3.4/lib/quarkus/
```

Given this, I'd like to split the package into two parts:

1. A base derivation with no plugins/config/etc
2. An optimised derivation which generates the 2.2MB and splices into the base

With some symlinks this should be possible, and I have a proof of concept which I'm now testing on my company's infrastructure.
