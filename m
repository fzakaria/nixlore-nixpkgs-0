From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: provide interface for supplying game assets
Date: Fri, 09 Oct 2026 00:09:25 +0000
Message-ID: <532473.c6071537909@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473#issuecomment-6071537909
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm not looking in the right place, but I don't see the dependency being added.

My game assets look like this

```nix
    pkgs.runCommand "wc2"
      {
        outputHashAlgo = "sha256";
        outputHashMode = "recursive";
        outputHash = "sha256-ZSEzPnWFwcNtZJJwZ2KcrlG42wB1m4w3Fryh06VrXu4=";
      }
      ''
        ln -s ${wc2setup} setup.exe
        ln -s ${wc2bin} setup-1.bin
        mkdir $out
        ${pkgs.innoextract}/bin/innoextract --silent --extract --exclude-temp -d $out setup.exe
      ''
```

So I'm expecting to see /nix/store/mfa78w1xcjmqi10bjj3y3nr7py8g6lfi-wc2 included in the dependencies of the new wargus, but when I run `nix-store --query  --referrers /nix/store/mfa78w1xcjmqi10bjj3y3nr7py8g6lfi-wc2` it produces no results. Is buildInputs only used for building and the resultant dependencies are determined by looking for library paths and symbolic link targets?
