From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Thu, 18 Sep 2025 15:30:58 +0000
Message-ID: <440943.r3240510168@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#pullrequestreview-3240510168
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would ask to split the ipv6 checking  into networks/default.nix
There is already a parse fromString method.

I think its valid to create an explicitly named type that also takes the version as argument:

```
      /** If no version is specified any version is okay? */
      ip = { version ? null }: mkOptionType {
        name = "ip ${version}"; # needs to be adjusted
        description = "ip ${version}"; # needs to be adjusted";
        descriptionClass = "noun";
        check = isString && lib.network.isIp version; # add to inherit at the top of the file
        merge = mergeEqualOption;
        functor =
            (elemTypeFunctor name {
              inherit version;
            })
            // {
              # Custom type merging required because of the "version" attribute
              # You might need to adjust this.
              binOp = lhs: rhs: if lhs.version == rhs.version then { inherit (lhs) version; } else null;
            };
      };
```

~Then ipv4 and ipv6 are subtypes~
Then ipv4 and ipv6 can be constructed as:

```nix
ipv4 = ip { version = 4; }:
ipv6 = ip { version = 6; }:
```
