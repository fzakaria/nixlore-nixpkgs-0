From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: forward features into passthru
Date: Fri, 26 Jun 2026 20:54:47 +0000
Message-ID: <535309.c4813367343@nixpkgs.nixlore.dev>
In-Reply-To: <535309@nixpkgs.nixlore.dev>
References: <535309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535309#issuecomment-4813367343
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that changing 
https://github.com/NixOS/nixpkgs/blob/c68fccff48a2b73033e5ffb5025c2bf7571f2157/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L555

to 

```nix
assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;
```

Would fix this specific issue, but there might be other unforeseen issues.
