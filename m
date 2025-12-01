From: "l-raider" <l-raider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadbeef
Date: Mon, 01 Dec 2025 16:11:54 +0000
Message-ID: <466710.c3597426666@nixpkgs.nixlore.dev>
In-Reply-To: <466710@nixpkgs.nixlore.dev>
References: <466710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466710#issuecomment-3597426666
X-GitHub-Login: l-raider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround by using the 25.05 package:
```
let
  oldstable = import
    (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/25.05.tar.gz")
    { config = config.nixpkgs.config; };
in
{

   environment.systemPackages = with pkgs; [
     (oldstable.deadbeef-with-plugins.override {
       plugins = [
         oldstable.deadbeefPlugins.mpris2
       ];
     })
   ];

}
```
