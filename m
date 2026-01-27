From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Tue, 27 Jan 2026 08:43:25 +0000
Message-ID: <480355.c3803880025@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3803880025
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there are many additional breaking effects of this, not all of which I have managed to solve yet for my corporate network.

For example, pkcs11-libtpm2 authentication requires mutable storage for some sqlite database, there's logic for reading smart card pins and all of this kind of stuff. I've been chasing down related bugs for a week, but since I also actually have work to do I can't spend more than half an hour or so on this a day and then just rollback to an old commit.

Ideally this would have been feature-flagged and not enabled by default until non-trivial use-cases (more complex than connecting to simple PKS based home wifi) are confirmed to be working, and if this isn't in a stable release yet this should probably still be done before the next stable release.

Anyways, for anyone finding this through errors such as `wpa_supplicant couldn't grab this interface` with more complex network setups: Check the logs of `wpa_supplicant` itself, and try `strace`'ing to to see what it's trying to read. In this state `wpa_supplicant` will not start at all (so other networks are also broken). In my case, to get it to start in general I had to add

```
  systemd.services.wpa_supplicant.serviceConfig.BindReadOnlyPaths = [
    "/run/current-system/sw/lib"
  ];
```

To give it access to the needed `.so` files for the configured PKCS11 modules. After this the supplicant could start and I could connect to fallback networks again. Still debugging all of the needed stuff for getting TPM-based auth to work again ...
