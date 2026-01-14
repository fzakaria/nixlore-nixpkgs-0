From: "Inarizxc" <Inarizxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktui: 1.2.0 -> 1.3.0
Date: Wed, 14 Jan 2026 19:28:42 +0000
Message-ID: <479475.c3751241407@nixpkgs.nixlore.dev>
In-Reply-To: <479475@nixpkgs.nixlore.dev>
References: <479475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479475#issuecomment-3751241407
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   postPatch = ''
>     substituteInPlace src/operations.rs \
>       --replace-fail "/usr/bin/disktui-helper" "${placeholder "out"}/bin/disktui-helper"
>   '';
> ```
After adding this, I get:
```
Running phase: patchPhase
substituteStream() in derivation disktui-1.2.0: ERROR: pattern /usr/bin/disktui-helper doesn't match anything in file 'src/operations.rs'
error: Cannot build '/nix/store/b3hg4zlycfhkjfmrgbn1n8gywx03q6mv-disktui-1.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bphym82snqjcw1wx4pwjis3ahn4a5hgb-disktui-1.2.0
       Last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/wrg1w7q6vn8haxlhyf7f61z6fjnm406i-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteStream() in derivation disktui-1.2.0: ERROR: pattern /usr/bin/disktui-helper doesn't match anything in file 'src/operations.rs'
       For full logs, run:
         nix log /nix/store/b3hg4zlycfhkjfmrgbn1n8gywx03q6mv-disktui-1.2.0.drv
```
