From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pynitrokey
Date: Fri, 29 Aug 2025 22:24:39 +0000
Message-ID: <438287.c3238428816@nixpkgs.nixlore.dev>
In-Reply-To: <438287@nixpkgs.nixlore.dev>
References: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287#issuecomment-3238428816
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that building pynitrokey with all of these fulfilled:

- from unstable
- with click overridden to be from #425929

works. The resulting overlay looks a bit, uh, non-pretty but oh well

The entire overlay if you really want it
```nix
(final: prev: {
  # see pkgs/development/interpreters/python/cpython/default.nix args
  python3 =
    let
      nixpkgsFromCommit =
        {
          rev,
          hash,
        }:
        let
          tree = pkgs.fetchzip {
            name = "nixpkgs-${rev}";
            url = "https://github.com/nixos/nixpkgs/archive/${rev}.tar.gz";
            hash = hash;
          };
        in
        import tree { };

      nixpkgsPr =
        {
          pr,
          hash,
        }:
        nixpkgsFromCommit {
          rev = "pull/${toString pr}/head";
          inherit hash;
        };
    in
    prev.python3.override {
      packageOverrides = (
        pyFinal: pyPrev: {
          pynitrokey = pyPrev.pynitrokey.override {
            click =
              (nixpkgsPr {
                pr = 425929;
                hash = "sha256-mGSaOQRMLFHMFQbMfPwiDQkVQiE25ijTV3oJUmXKn4s=";
              }).python3Packages.click.override
                {
                  buildPythonPackage = pyPrev.buildPythonPackage;
                };
          };
        }
      );
    };
})
```
