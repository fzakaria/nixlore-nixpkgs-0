From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Sat, 31 Jan 2026 09:09:22 +0000
Message-ID: <483785.c3827966106@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3827966106
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked between 88d3861..c5296fd but nothing stands out. The only vaguely related network changes are these:

```
a5107b0c0f1c linux_6_12: 6.12.66 -> 6.12.67
df83b15f96b8 linux_6_18: 6.18.6 -> 6.18.7
5ba0f87669d1 nixos/initrd-network: fix defaultText rendering of udhcpc.enable option in search
ad69c9b28c01 nixos/networking-interfaces: stop installing wireless packages
```

~The test we have for bridges `nixosTests.networking.scripted.bridge` is good, so I have no idea what your issue could be.~

Actually `nixosTests.networking.scripted.gre` also uses bridges and is timing out, so there's something going on. I'm trying to bisect.
