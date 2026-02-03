From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Tue, 03 Feb 2026 14:59:35 +0000
Message-ID: <485682.c3841849106@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3841849106
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the next person to test this easier than the way I was trying to test it originally, a flake
```nix
{
  inputs.nixpkgs.url = "git+file:/home/<YOUR_USERNAME>/YOUR/LOCAL/nixpkgs";
  outputs =
    { nixpkgs, ... }:
    {
      packages = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default =
            (pkgs.nixosOptionsDoc {
              options =
                (nixpkgs.lib.nixosSystem {
                  inherit (pkgs) system;
                  modules = [ ];
                }).options;
            }).optionsJSON;
        }
      );
    };
}
```
I have no idea how to improve it from here, nothing I am trying is working, although this is a very reliable way to test it it seems.

I am using determinate nix to trigger this issue. I changed my nix version so that I could reproduce the bug, and that was what I did in order to do that. I forgot that this might be specific to that version.
