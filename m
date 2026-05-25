From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Mon, 25 May 2026 11:46:49 +0000
Message-ID: <523427.c4534000608@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4534000608
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4533967295 from @PedroHLC :

With this configuration :

```nix
{ pkgs, ... }:
{
   programs = {
     steam = {
       enable = true;
       # gamescopeSession.enable = true; # hotfix for https://github.com/NixOS/nixpkgs/issues/523427
       protontricks.enable = true;
       extest.enable = true;
       remotePlay.openFirewall = true;
       localNetworkGameTransfers.openFirewall = true;
     };
 
     gamescope = {
       enable = true;
       capSysNice = true;
     };
 
     gamemode.enable = true;
   };
 
   environment.systemPackages = with pkgs; [
     gamescope-wsi
   ];
}

```

Here is what I got :

```console
❯ ls "~/.local/share/Steam/.steam-enable-steamrt64-client"
Error: nu::shell::io::not_found

  × Not found
   ╭─[repl_entry #2:1:4]
 1 │ ls "~/.local/share/Steam/.steam-enable-steamrt64-client"
   ·    ──────────────────────────┬──────────────────────────
   ·                              ╰── Not found
   ╰────
  help: '/home/malix/~/.local/share/Steam/.steam-enable-steamrt64-client' does
        not exist
```
