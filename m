From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isa-l: mark unbroken for aarch64-darwin and i686-linux
Date: Mon, 29 Jun 2026 22:24:26 +0000
Message-ID: <536654.c4837781131@nixpkgs.nixlore.dev>
In-Reply-To: <536654@nixpkgs.nixlore.dev>
References: <536654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536654#issuecomment-4837781131
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WTF, this unblocks many things 😅

I think it just changes the test inputs for `python3Packages.aiohttp`:
```nix
    # broken on aarch64-darwin
    (if lib.meta.availableOn stdenv.hostPlatform isa-l then isal else null)
```

might make sense to get rid of this line too then.
