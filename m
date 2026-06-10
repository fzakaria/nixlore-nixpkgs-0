From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ariang
Date: Wed, 10 Jun 2026 18:22:28 +0000
Message-ID: <523144.c4673154881@nixpkgs.nixlore.dev>
In-Reply-To: <523144@nixpkgs.nixlore.dev>
References: <523144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523144#issuecomment-4673154881
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround
```
ariang = unstable.callPackage <nixpkgs-unstable/pkgs/by-name/ar/ariang/package.nix> {
    buildNpmPackage = args: unstable.buildNpmPackage (args // {
      version = "1.3.14";
      src = pkgs.fetchFromGitHub {
        owner = "timhae";
        repo = "AriaNg";
        rev = "7d0538b";
        hash = "sha256-iUgUT1Vq0KExDT+xSrbvZDDs48GOk+gE6wPAKooFhuU=";
      };
      npmDepsHash = "sha256-XHoPPrebNgGZnVQmA0d5OeR+ZWJQEdZU4Ibcbd80/oM=";
    });
  };
```
but anyways can we maybe downgrade the npm version for this somehow or configure npm to not update the lockfile. Just wondering as the upstream change seems to be hard to get in :D
