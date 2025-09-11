From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Thu, 11 Sep 2025 19:17:06 +0000
Message-ID: <442137.c3282325162@nixpkgs.nixlore.dev>
In-Reply-To: <442137@nixpkgs.nixlore.dev>
References: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137#issuecomment-3282325162
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to install plugins you are going to reference from a config. Could probably be handled in a better way, though. 


```nix
    programs.anyrun = {
      enable = true;
      config = {
        plugins = [
          "${config.programs.anyrun.package}/lib/libapplications.so"
          "${config.programs.anyrun.package}/lib/libdictionary.so"
          "${config.programs.anyrun.package}/lib/librink.so"
          "${config.programs.anyrun.package}/lib/libshell.so"
          "${config.programs.anyrun.package}/lib/libsymbols.so"
          "${config.programs.anyrun.package}/lib/libstdin.so"
          "${config.programs.anyrun.package}/lib/libtranslate.so"
          "${config.programs.anyrun.package}/lib/libwebsearch.so"

          anyrun-nixos-options.packages.${system}.default
        ];
```
