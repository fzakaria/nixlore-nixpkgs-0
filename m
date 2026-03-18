From: "Alxandr" <Alxandr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Wed, 18 Mar 2026 09:25:37 +0000
Message-ID: <464575.c4080999872@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4080999872
X-GitHub-Login: Alxandr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seemingly working work-around for now:

```nix
    let
      combined = with pkgs.dotnetCorePackages; combinePackages [
        sdk_10_0
        sdk_9_0
        sdk_8_0
      ];

      copied = pkgs.runCommand "dotnet" {} ''
        mkdir -p "$out"/share/dotnet
        cp -aL "${combined}"/share/dotnet/. "$out"/share/dotnet/

        cp -aL "${combined}"/nix-support "$out"/nix-support

        mkdir -p "$out"/bin
        ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
      '';
    in copied;
```

Obvious disadvantage being that one ends up with multiple copies in the store, but for me that's better than not working at least.
