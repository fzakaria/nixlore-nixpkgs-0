From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Mon, 29 Jun 2026 13:19:59 +0000
Message-ID: <536623.c4833056236@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4833056236
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is wondering, this can be overridden on a per-package basis. I have had to do this as a temporary fix myself:

```nix
(final: prev: {
    podman-desktop = prev.podman-desktop.override {
        # pnpm 10.29.2 is marked insecure; these packages only need a pnpm 10 builder.
        pnpm_10_29_2 = final.pnpm_10;
    };

    signal-desktop = prev.signal-desktop.override {
        pnpm_10_29_2 = final.pnpm_10;
    };

    vesktop = prev.vesktop.override {
        pnpm_10_29_2 = final.pnpm_10;
    };
})
```

This will work as long as the package expression is structured so that it accepts substitutions.
