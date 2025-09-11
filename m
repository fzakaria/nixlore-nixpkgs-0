From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scx.full
Date: Thu, 11 Sep 2025 15:09:25 +0000
Message-ID: <441768.c3281318048@nixpkgs.nixlore.dev>
In-Reply-To: <441768@nixpkgs.nixlore.dev>
References: <441768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441768#issuecomment-3281318048
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a workaround:

```nix
    services.scx.package = pkgs.scx.full.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace meson.build \
          --replace-fail '/bin/bash' '${lib.getExe pkgs.bash}'
      '';
    });
```
