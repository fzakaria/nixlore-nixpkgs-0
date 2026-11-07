From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_xppen=5F4_4.0.7-250117_=E2=86=92_xppen=5F4_?= =?utf-8?q?4.0.15-260422?=
Date: Sat, 07 Nov 2026 12:44:12 +0000
Message-ID: <584317.c6707100393@nixpkgs.nixlore.dev>
In-Reply-To: <584317@nixpkgs.nixlore.dev>
References: <584317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584317#issuecomment-6707100393
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No worries, in your `configuration.nix` file you can add an [overlay](https://wiki.nixos.org/wiki/Overlays) to use xppen_4 from the PR, and enable the xppen module that will install that package (with a better integration than `environment.systemPackages = [ pkgs.xppen_4 ];` so it's not needed), full example:
> ```nix
> { pkgs, ... }:
> 
> {
>   nixpkgs.overlays = [
>     (
>       final: prev:
>       let
>         nixpkgs-xppen-4-0-15 = builtins.fetchTarball "https://github.com/gepbird/nixpkgs/archive/bump/xppen_4/4.0.15.tar.gz";
>         pkgs-xppen-4-0-15 = import nixpkgs-xppen-4-0-15 {
>           inherit (prev.stdenv.hostPlatform) system;
>         };
>       in
>       {
>         inherit (pkgs-xppen-4-0-15) xppen_4;
>       }
>     )
>   ];
> 
>   programs.xppen.enable = true;
> 
>   # your other configuration lives here like:
>   environment.systemPackages = with pkgs; [
>     # ...
>   ];
> }
> ```
> 
> Then rebuild your system, start xppen (desktop shortcot or `PenTablet` binary from a terminal`) and click around in the UI for a few minutes :)

I actually found your nixpkgs-patcher project and ended up using that :)

The driver works perfectly with my XP-Pen Artist 12 3rd Generation. No issues whatsoever.
