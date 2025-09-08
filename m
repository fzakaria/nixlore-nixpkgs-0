From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel 6.12: Recent regression screen freezes
Date: Mon, 08 Sep 2025 18:06:24 +0000
Message-ID: <441192.c3267359875@nixpkgs.nixlore.dev>
In-Reply-To: <441192@nixpkgs.nixlore.dev>
References: <441192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441192#issuecomment-3267359875
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed it down to the Linux kernel!

what works:
`boot.kernelPackages = nixpkgs.linuxPackages_6_12;` aka 
`Linux nixos-xps15 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64 GNU/Linux`

what causes freezes:
`boot.kernelPackages = nixpkgsNew.linuxPackages_6_12;` aka
`Linux nixos-xps15 6.12.44 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug 28 14:31:16 UTC 2025 x86_64 GNU/Linux`

or
`boot.kernelPackages = nixpkgsNew.linuxPackages_6_16;`


`nixpkgsNew` is from:
```
    "nixpkgs-2505-new": {
      "locked": {
        "lastModified": 1757020766,
        "narHash": "sha256-PLoSjHRa2bUbi1x9HoXgTx2AiuzNXs54c8omhadyvp0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "fe83bbdde2ccdc2cb9573aa846abe8363f79a97a",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-25.05",
        "repo": "nixpkgs",
        "type": "github"
      }
```

and `nixpkgs` is from"
```
    "nixpkgs-2505": {
      "locked": {
        "lastModified": 1754689972,
        "narHash": "sha256-eogqv6FqZXHgqrbZzHnq43GalnRbLTkbBbFtEfm1RSc=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "fc756aa6f5d3e2e5666efcf865d190701fef150a",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-25.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
