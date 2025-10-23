From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: add versions
Date: Thu, 23 Oct 2025 07:53:34 +0000
Message-ID: <450373.c3435605850@nixpkgs.nixlore.dev>
In-Reply-To: <450373@nixpkgs.nixlore.dev>
References: <450373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450373#issuecomment-3435605850
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D7TUN6 I just tested the following:
```nix
  services.minecraft-server = {
    enable = true;
    eula = true;
    package = (
      pkgs.papermc.overrideAttrs ({
        version = "1.7.10-2025";
        "hash" = "sha256-M3cgeNkunbsCdgLaAWUk7ymvW0wS6t2sH+JGWwEQgYU=";
      })
    );
  };
```

```log
evaluation warning: papermc-1.21.8-56 was overridden with `version` but not `src` at […]
```
This warning can be ignored! Since `src` is calculated by parsing `version`, we implicitly also overwrite `src`. 

If that works for you, feel free to close the PR :)
