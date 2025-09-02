From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Allow users to set nativeInstallCheckInputs and installCheckInputs
Date: Tue, 02 Sep 2025 18:16:34 +0000
Message-ID: <439663.c3246344641@nixpkgs.nixlore.dev>
In-Reply-To: <439663@nixpkgs.nixlore.dev>
References: <439663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439663#issuecomment-3246344641
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the changed packages there are several that are silently not doing anything:

- [cfclient](https://search.nixos.org/packages?channel=unstable&show=cfclient&from=0&size=50&sort=relevance&type=packages&query=cfclient)
Downstream rebuild.
- [github-to-sops](https://search.nixos.org/packages?channel=unstable&show=github-to-sops&from=0&size=50&sort=relevance&type=packages&query=github-to-sops)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/by-name/gi/github-to-sops/package.nix#L38-L39
- [kcc](https://search.nixos.org/packages?channel=unstable&show=kcc&from=0&size=50&sort=relevance&type=packages&query=kcc)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/by-name/kc/kcc/package.nix#L62-L63
- [mike](https://search.nixos.org/packages?channel=unstable&show=mike&from=0&size=50&sort=relevance&type=packages&query=mike)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/development/python-modules/mike/default.nix#L48-L50

- [nvitop](https://search.nixos.org/packages?channel=unstable&show=nvitop&from=0&size=50&sort=relevance&type=packages&query=nvitop)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/by-name/nv/nvitop/package.nix#L29-L33

- [python312Packages.cflib](https://search.nixos.org/packages?channel=unstable&show=python312Packages.cflib&from=0&size=50&sort=relevance&type=packages&query=python312Packages.cflib)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/development/python-modules/cflib/default.nix#L60-L64
- [python312Packages.fmpy](https://search.nixos.org/packages?channel=unstable&show=python312Packages.fmpy&from=0&size=50&sort=relevance&type=packages&query=python312Packages.fmpy)
https://github.com/NixOS/nixpkgs/blob/d7600c775f877cd87b4f5a831c28aa94137377aa/pkgs/development/python-modules/fmpy/default.nix#L150-L152
- [python312Packages.mike](https://search.nixos.org/packages?channel=unstable&show=python312Packages.mike&from=0&size=50&sort=relevance&type=packages&query=python312Packages.mike)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/development/python-modules/mike/default.nix#L48-L50
- [python313Packages.cflib](https://search.nixos.org/packages?channel=unstable&show=python313Packages.cflib&from=0&size=50&sort=relevance&type=packages&query=python313Packages.cflib)
- [python313Packages.fmpy](https://search.nixos.org/packages?channel=unstable&show=python313Packages.fmpy&from=0&size=50&sort=relevance&type=packages&query=python313Packages.fmpy)
- [python313Packages.mike](https://search.nixos.org/packages?channel=unstable&show=python313Packages.mike&from=0&size=50&sort=relevance&type=packages&query=python313Packages.mike)
- [snakefmt](https://search.nixos.org/packages?channel=unstable&show=snakefmt&from=0&size=50&sort=relevance&type=packages&query=snakefmt)
https://github.com/NixOS/nixpkgs/blob/59a49e8d3e9f561dde331969bcd0c13c8438e623/pkgs/by-name/sn/snakefmt/package.nix#L34-L36
