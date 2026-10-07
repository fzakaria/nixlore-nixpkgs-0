From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 22:02:48 +0000
Message-ID: <571491.rc4212459943@nixpkgs.nixlore.dev>
In-Reply-To: <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev> <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491#discussion_r4212459943
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
> @@ -1,69 +1,67 @@
> [...]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  postPatch = ''
> +    patchShebangs tests
> +    # The scripts the tests install with have to run under a shell that
> +    # installwatch can be preloaded into. The sandbox's /bin/sh may be a
> +    # static busybox, which LD_PRELOAD cannot reach.
> +    substituteInPlace tests/tests/*.sh --replace-quiet '#!/bin/sh' '#!${runtimeShell}'

```suggestion
    # These files embed shell scripts inside HEREDOCS, which patchShebangs doesn't handle
    substituteInPlace tests/tests/*.sh --replace-quiet '#!/bin/sh' '#!${runtimeShell}'
```
