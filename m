From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsoup-2.74.3: Can't get rid of it after upgrading to 25.11
Date: Tue, 16 Dec 2025 08:39:06 +0000
Message-ID: <471013.c3659406818@nixpkgs.nixlore.dev>
In-Reply-To: <471013@nixpkgs.nixlore.dev>
References: <471013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471013#issuecomment-3659406818
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @IncredibleLaser ,

I've just tried this:
```
nix why-depends .config/nixos#nixosConfigurations.acb-nixos.config.system.build.toplevel .config/nixos#nixosConfigurations.acb-nixos.pkgs.libsoup_2_4 --show-trace
```

The `--show-trace` did the trick for me!

And I get this:
```
...
… while evaluating derivation 'ario-1.6'
...
```

So I removed `ario` from my list of packages and my problem was solved!

Thanks for your help!
