From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Wed, 24 Sep 2025 16:28:50 +0000
Message-ID: <445799.rc2376367492@nixpkgs.nixlore.dev>
In-Reply-To: <445799.patch.94a62b70da0d@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.patch.94a62b70da0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2376367492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -52,6 +53,12 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace Makefile \
>        --replace "CC := gcc" "CC ?= $CC"
> +  ''
> +  + lib.optionalString (!withRoutel) ''
> +    # this would work via "SCRIPTS=" as makeflag but that would drop *all*
> +    # scripts if someone adds scripts in the future.
> +    substituteInPlace ip/Makefile --replace-fail "SCRIPTS=routel" "SCRIPTS="

Yeah seems to be not that big of an improvement over `ip r`:

```
nix-shell-env % routel
Dst             Gateway         Prefsrc         Protocol Scope   Dev              Table
default         192.168.188.1   192.168.188.32  dhcp             wlp192s0
100.64.29.29                                                     hyprspace
100.64.69.245                                                    hyprspace
100.64.87.183                                                    hyprspace
100.64.102.61                                                    hyprspace
100.64.103.186                                                   hyprspace
100.64.249.29                                                    hyprspace
172.17.0.0/16                   172.17.0.1      kernel   link    docker0
192.168.188.0/24                 192.168.188.32  kernel   link    wlp192s0
100.64.32.202                   100.64.32.202   kernel   host    hyprspace        local
127.0.0.0/8                     127.0.0.1       kernel   host    lo               local
127.0.0.1                       127.0.0.1       kernel   host    lo               local
127.255.255.255                 127.0.0.1       kernel   link    lo               local
172.17.0.1                      172.17.0.1      kernel   host    docker0          local
172.17.255.255                  172.17.0.1      kernel   link    docker0          local
192.168.188.32                  192.168.188.32  kernel   host    wlp192s0         local
192.168.188.255                 192.168.188.32  kernel   link    wlp192s0         local

nix-shell-env % ip r
default via 192.168.188.1 dev wlp192s0 proto dhcp src 192.168.188.32 metric 600
100.64.29.29 dev hyprspace metric 3000
100.64.69.245 dev hyprspace metric 3000
100.64.87.183 dev hyprspace metric 3000
100.64.102.61 dev hyprspace metric 3000
100.64.103.186 dev hyprspace metric 3000
100.64.249.29 dev hyprspace metric 3000
172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 linkdown
192.168.188.0/24 dev wlp192s0 proto kernel scope link src 192.168.188.32 metric 600
```

Not even does the colors that iproute2 has.
