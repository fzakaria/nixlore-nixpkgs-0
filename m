From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 09:14:15 +0000
Message-ID: <502388.c4235236120@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4235236120
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from the last PR to this one, and I'm getting:
```
otbr-agent.service: Failed to execute /nix/store/rz7whg4diwyjiazxbzks9b4nzc890ji2-ot-br-posix-0-unstable-2025-06-12/bin/otbr-firewall: No such file or directory
otbr-agent.service: Failed at step EXEC spawning /nix/store/rz7whg4diwyjiazxbzks9b4nzc890ji2-ot-br-posix-0-unstable-2025-06-12/bin/otbr-firewall: No such file or directory
```

I need to make an overlay:
```nix
  openthread-border-router = prev.openthread-border-router.overrideAttrs (oldAttrs: {
    postFixup = lib.concatStringsSep "\n" [
      (oldAttrs.postFixup or "")
      ''
        substituteInPlace $out/bin/otbr-firewall \
          --replace-fail '#!/bin/bash' '#!${bash}/bin/bash'
      ''
    ];
  });
```
