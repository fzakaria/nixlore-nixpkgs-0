From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: 2.44.0 -> 2.46.0
Date: Sun, 04 Jan 2026 16:45:51 +0000
Message-ID: <476774.c3708239606@nixpkgs.nixlore.dev>
In-Reply-To: <476774@nixpkgs.nixlore.dev>
References: <476774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476774#issuecomment-3708239606
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok... when testing this on my machine running NixOS 25.11 (picking only the package.nix file), I've found a problem:

```
error: hash mismatch in fixed-output derivation '/nix/store/n2pcmaklrpzr41ll085kbhjgzn8iqakq-kimai-composer-vendor-2.45.0.drv':         
         specified: sha256-NfYDxZ1dS6gb/s/7te7PBkqja6Ln32wCRLsUtROjKBc=                                                                 
            got:    sha256-bJg1NI1MO+JTpWVNDNRsZCSF8XNNyUtNV7KfZqMfymE=
```

It turns out that the composer vendor directory's hash is not stable. This is something that (I think) I've seen before, but didn't bother to investigate. But now we cannot merge this without causing Hydra to fail.

I'll have to investigate this, but I'm not sure if I'll have time anytime soon...
