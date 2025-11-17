From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Mon, 17 Nov 2025 11:03:53 +0000
Message-ID: <440958.c3541200637@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3541200637
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried looking into this and, actually, I am not really sure what the problem is. I have no problem building `pkgsStatic.wireguard-go` with current master (on x86_64-linux):

```
$ nix build .#pkgsStatic.wireguard-go
$ nix path-info --derivation ./result
/nix/store/7xpjjfn7nkxkdi4l57n26xf9x03l3y7n-wireguard-go-static-x86_64-unknown-linux-musl-0.0.20250522.drv
$ file ./result/bin/wireguard-go
./result/bin/wireguard-go: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
$ ./result/bin/wireguard-go       
┌──────────────────────────────────────────────────────┐
│                                                      │
│   Running wireguard-go is not required because this  │
│   kernel has first class support for WireGuard. For  │
│   information on installing the kernel module,       │
│   please visit:                                      │
│         https://www.wireguard.com/install/           │
│                                                      │
└──────────────────────────────────────────────────────┘
Usage: ./result/bin/wireguard-go [-f/--foreground] INTERFACE-NAME
```

Can it be that this has already been fixed somewhere else in the Nixpkgs Go ecosystem since your PR?
