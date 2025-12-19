From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LyX: add option to install dictionaries for the spell checker
Date: Fri, 19 Dec 2025 10:04:26 +0000
Message-ID: <472316.c3674398357@nixpkgs.nixlore.dev>
In-Reply-To: <472316@nixpkgs.nixlore.dev>
References: <472316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472316#issuecomment-3674398357
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few things here I'm not sure about:
1. For some reason I had to add `hunspell` and `hunspellWithDicts` to the `buildInputs` even though, as far as I understand, just `hunspellWithDicts` should have been enough.
https://github.com/NixOS/nixpkgs/blob/30ca29a19f717fbfaea60639f03cfda5c5c98889/pkgs/applications/misc/lyx/default.nix#L44-L46
2. This causes LyX to be compiled locally and every time a user changes the list of dictionaries (unless LyX with that specific set of dictionaries has already been compiled). Is there a way to avoid compilation?

Example usage:
Launch LyX in a shell,  press `Ctrl+N`, type something then press `f7`.
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=pull/472316/head";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        (lyx.withDicts (ds: with ds; [en_US]))
      ];

      shellHook = ''
        unset SOURCE_DATE_EPOCH
      '';
    };
  };
}

```
