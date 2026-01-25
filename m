From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pantalaimon: builder failed with exit code 1
Date: Sun, 25 Jan 2026 15:18:31 +0000
Message-ID: <471407.c3796826324@nixpkgs.nixlore.dev>
In-Reply-To: <471407@nixpkgs.nixlore.dev>
References: <471407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471407#issuecomment-3796826324
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, we can disable the failing pytests:

```nix
nixpkgs.overlays = [ 
  (final: prev: { 
    pantalaimon = prev.pantalaimon.overrideAttrs { dontUsePytestCheck = "please dont"; };
  })
];
```

Yes, I am also confused by the specialized flag: https://discourse.nixos.org/t/disable-python-testing-in-flake/46381/6
