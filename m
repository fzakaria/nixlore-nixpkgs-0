From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Mon, 29 Jun 2026 17:21:09 +0000
Message-ID: <535735.rc3493524650@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3486443340@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3486443340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3493524650
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  # fails 8 out of 24 tests, problems when loading libc.so.6

Gotcha! The `doCheck = stdenv.name == "stdenv-linux"` condition was actually a no-op: patchelf is part of the stdenv bootstrap, so it's built by a bootstrap stage stdenv, never the final stdenv-linux. The condition is therefore never true, so the suite has never run via that attribute.

Setting `doCheck = true` would run the full suite on the bootstrap critical path that every build depends on, which we want to avoid. So I went with the same approach gzip uses for the same situation: keep `doCheck = false` and expose the suite out of band via passthru.tests:

```nix
passthru.tests.makecheck = patchelf.overrideAttrs { doCheck = true; };
```

That rebuilds patchelf with checks enabled, so normal builds still exercise them without slowing the bootstrap.
