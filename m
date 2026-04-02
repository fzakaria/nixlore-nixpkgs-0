From: "tlxpro" <tlxpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Thu, 02 Apr 2026 10:56:17 +0000
Message-ID: <485220.c4176442448@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4176442448
X-GitHub-Login: tlxpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had issues with secureboot with hvf. I had to override OVMF and add a qemu argument. Maybe this can help investigate further.

```nix
OVMFNoSecureBoot = super.OVMFFull.override {
    secureBoot = false;
    tpmSupport = true;
    msVarsTemplate = false;
}
```

```
-global driver=cfi.pflash01,property=secure,value=off
```
