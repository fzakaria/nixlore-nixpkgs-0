From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: litellm: missing prisma client
Date: Thu, 18 Dec 2025 08:22:11 +0000
Message-ID: <432925.c3668991405@nixpkgs.nixlore.dev>
In-Reply-To: <432925@nixpkgs.nixlore.dev>
References: <432925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432925#issuecomment-3668991405
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been digging into this issue a little bit. I don't have time to continue this right now, but if someone would like to continue, this is what I've found.

First off, I used `nix edit nixpkgs#litellm` to get the package definition of litellm and store it in a `default.nix` in a new folder. I created this `flake.nix` to load it:

```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    with pkgs;
    python3Packages.callPackage ./default.nix {};
  };
}
```

From this, I ran `nix develop` to get into a development shell and `genericBuild` to build the package. To be able to run `prisma generate` at all, I added this to the package definition in `default.nix`:

```
  depsBuildBuild = [ 
    prisma 
    prisma-engines
    nodejs
  ];
```

now it's possible to run `prisma generate`, but by default, `prisma-client-py` tries to build the files in the same place as the schema, which is in the nix store. So I modified `schema.prisma` to add an `output` directory:

```
generator client {
  provider = "prisma-client-py"
  output = "./generated"
}
```

This still does not work, because for some reason, the directory generated is read-only. There is [an issue](https://github.com/RobertCraigie/prisma-client-py/issues/917) mentioning this issue, and there is even [a commit](https://github.com/RobertCraigie/prisma-client-py/commit/f6aa3fe650f82129bfbee2915bce4c5761d5014f) which attempts to fix the issue, but `prisma-client-py` has been archived at this point. 

I guess there is something with how `prisma generate` copies out the base library code from the nix library into the current working directory, but does not fix any permissions, which breaks the build.
