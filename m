From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 16:35:26 +0000
Message-ID: <482280.c3779483934@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#issuecomment-3779483934
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if I should replace
> 
> ```nix
> dontCargoBuild = true;
> dontCargoCheck = true;
> dontCargoInstall = true;
> ```
> 
> with custom
> 
> ```
> buildCAPI = true;
> ```

I think it is reasonable to for example want to rely on `cargo cbuild` but not use `cargo cinstall` for installation, or to run the regular Rust tests but not `cargo ctest`.

In my variant I split the hooks up, which requires one to specifically depend on the ones intended to be run, but if you keep them together in one derivation like you have been doing so far, it might actually be advantageous to have `cargo‐c`‐specific flags (like `dontCargoCBuild`, …).

> Maybe also rename `cargoc*Hook` to `cargoC*Hook`.

I also prefer the latter.
