From: "ld-cd" <ld-cd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-hardware: Enable of_pmem/nd_pmem for U-Boot netinst
Date: Wed, 03 Jun 2026 22:35:45 +0000
Message-ID: <527458.c4617279080@nixpkgs.nixlore.dev>
In-Reply-To: <527458@nixpkgs.nixlore.dev>
References: <527458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527458#issuecomment-4617279080
X-GitHub-Login: ld-cd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed functional on real hardware (ROCK 5B+), the DT node that results (with $load_addr at 0x1000000) is:
```
        pmem@1000000 {
                compatible = "pmem-region";
                volatile;
                reg = <0x00 0x1000000 0x00 0x56c00000>;
        };
```
