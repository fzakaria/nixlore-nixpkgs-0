From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Fri, 19 Dec 2025 18:30:54 +0000
Message-ID: <471670.c3676093640@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#issuecomment-3676093640
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core dumped after applying the hardening options

```console
Dec 19 18:24:18 timah systemd[1]: Failed to start Caddy.
Dec 19 18:24:18 timah systemd[1]: caddy.service: Failed with result 'core-dump'.
Dec 19 18:24:18 timah systemd[1]: caddy.service: Main process exited, code=dumped, status=31/SYS
Dec 19 18:24:18 timah systemd[1]: systemd-coredump@17-18-2192_2193-0.service: Consumed 832ms CPU time, 225M memory peak, 436.3M read from disk, 426.5M written to disk.
Dec 19 18:24:18 timah systemd[1]: systemd-coredump@17-18-2192_2193-0.service: Deactivated successfully.
Dec 19 18:24:17 timah systemd-coredump[2193]: [🡕] Process 2090 (caddy) of user 239 dumped core.

                                              Module /nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy without build-id.
                                              Stack trace of thread 2101:
                                              #0  0x000000000040816e n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x816e)
                                              #1  0x00000000004e8fea n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0xe8fea)
                                              #2  0x00000000004e66d8 n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0xe66d8)
                                              #3  0x0000000000519a3a n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x119a3a)
                                              #4  0x0000000001656ef0 n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x1256ef0)
                                              #5  0x0000000001659726 n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x1259726)
                                              #6  0x00000000016585a5 n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x12585a5)
                                              #7  0x0000000001658d1a n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x1258d1a)
                                              #8  0x000000000048c201 n/a (/nix/store/p3izpdripind2i9nb0ph2iapdf2vcf3f-caddy-2.10.2/bin/caddy + 0x8c201)
                                              ELF object binary architecture: AMD x86-64
```

most likely caused by souin cache

```nix
caddy.withPlugins {
  hash = "sha256-NEtEjwdfRqz1j7wd886KCdMog5kbDR2qHB2z9+ZeBPU=";
  plugins = [
    "github.com/WeidiDeng/caddy-cloudflare-ip@v0.0.0-20231130002422-f53b62aa13cb"
    "github.com/caddy-dns/cloudflare@v0.2.3-0.20251204174556-6dc1fbb7e925"
    "github.com/caddyserver/cache-handler@v0.16.0"
    "github.com/darkweak/souin@v1.7.8"
    "github.com/darkweak/storages/badger/caddy@v0.0.15"
    "github.com/ss098/certmagic-s3@v0.0.0-20250922022452-8af482af5f39"
    "github.com/tailscale/caddy-tailscale@v0.0.0-20251204171825-f070d146dd61"
    "github.com/ueffel/caddy-brotli@v1.6.0"
  ];
}
```

edit: to add some more context, i have 10 machines running caddy and of which importing a module using on [`cache`](https://github.com/stepbrobd/dotfiles/blob/0259f37d3bc7db5b0f7787ae3a52cfd2787ff44a/modules/nixos/anycast.nix#L42) directive from [souin](https://docs.souin.io/docs/middlewares/caddy/), core dumps right after getting a request to that specific site with `cache`
