From: "sigasigasiga" <sigasigasiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Fri, 08 May 2026 08:32:11 +0000
Message-ID: <516899.c4404948292@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4404948292
X-GitHub-Login: sigasigasiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

⚠️ The whole thing is vibe-coded and I cannot verify that it is a good piece of code because I'm new to Nix :( ⚠️ 
But it gets the job done and I hope this junk is somehow helpful in the context of this bug. 

So I got it working with this `package.nix`:
```nix
{ lib
, buildFHSEnv
, github-copilot-cli
}:

buildFHSEnv {
  name = "github-copilot-cli";

  targetPkgs = pkgs: with pkgs; [
    github-copilot-cli
    libsecret

    # NOTE FROM A HUMAN
    # glib is absolutely required here because libsecret depends on it and keyring support is broken without it
    # Even though I find it strange that it doesn't get pulled automatically and has to be specified manually
    glib
  ];

  # Dynamically points to the main executable of the GitHub Copilot CLI package
  runScript = lib.getExe github-copilot-cli;

  meta = with lib; {
    description = "GitHub Copilot CLI executed within an FHS-compatible sandbox";
    homepage = "https://github.com/github/copilot-cli";
    license = licenses.unfree;
    platforms = platforms.linux;
  };
}
```

`flake.nix`:
```nix
{
  description = "FHS Sandbox for GitHub Copilot CLI";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in
    {
      packages.${system}.default = pkgs.callPackage ./package.nix { };
    };
}
```

To run it place these files in a folder and then invoke `nix run .` in the same directory.
