From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotools: collision with gopls with modernize
Date: Tue, 14 Apr 2026 05:14:04 +0000
Message-ID: <509480.c4241440177@nixpkgs.nixlore.dev>
In-Reply-To: <509480@nixpkgs.nixlore.dev>
References: <509480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509480#issuecomment-4241440177
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! I was not sure what is going on and just wanted to highlight the error I observed.

Stripping out the binary in the **gopls** build `postBuild` is not by any chance possible? AFAICT **gopls** will bake the modernize features into its own binary, right?

But if thats not the case it is fine for me it is fine to leave things as they are. 
Building up the tree with **gopls** depending on **modernize** might make things too complicated?



Here is a possible workaround for other people facing this issue:
```nix
{ pkgs, ... }:
let
  gotoolsWithoutModernize = pkgs.symlinkJoin {
    name = "gotools-without-modernize";
    paths = [ pkgs.gotools ];
    postBuild = ''
      rm -f "$out/bin/modernize"
    '';
  };
in
{
  home.packages = [
    pkgs.gopls
    gotoolsWithoutModernize
  ];
}
```
