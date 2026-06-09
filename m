From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 09 Jun 2026 19:27:49 +0000
Message-ID: <529920.rc3383294768@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3383294768
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/with-plugins.nix b/pkgs/by-name/pa/packer/with-plugins.nix

`runCommand` is a bit of a weirdo as a derivation builder, so I would not recommend using it for building a transparent wrapper. 

The best way (in my opinion) for wrappers these days is `lib.extendMkDerivation`, something you are familiar with. Something like:

`package.nix`
```nix
{
  withPackages = f: (callPackage ./with-plugins { packer = finalAttrs.finalPackage; }) { selector = f; };
}
```

`with-plugins`
```nix
lib.extendMkDerivation {
  constructDrv = buildEnv;

  excludeDrvArgNames = [ "selector" ];

  extendDrvArgs = 
    finalAttrs: 
    { 
      selector ? (_: []),
    }:
    {
      pname = packer.pname + "-env";

      pathsToLink = [ "/bin" ];
      derivationArgs.nativeBuildInputs = [ makeBinaryWrapper ];
      postBuild = ''makeWrapper''; };
    };
}
The above is not complete and maybe not even how you may want to do it.
