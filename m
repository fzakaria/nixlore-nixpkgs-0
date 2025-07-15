From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:42:34 +0000
Message-ID: <425221.rc2206691012@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206511183@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206511183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206691012
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/update.py b/pkgs/games/fabric-servers/update.py
> @@ -0,0 +1,75 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i python3 -p python3Packages.requests

On my machine, this change does not work (throws a syntax error about an unexpected ')'). The fix is to add quotes so it becomes:

```python
#!nix-shell -i python3 -p 'python3.withPackages (p: [p.requests])'
```

Fixed by commit https://github.com/NixOS/nixpkgs/pull/425221/commits/49dacd158ebf47b971798210c7bb53f7e1c74787.
