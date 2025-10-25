From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Sat, 25 Oct 2025 17:54:48 +0000
Message-ID: <455432.c3446971538@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-3446971538
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin isn't building

```sh
❯ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A python3Packages.kaleido
error:
       … while evaluating the attribute 'drvPath'
         at /Users/seclark/development/nixpkgs/lib/customisation.nix:430:7:
          429|     // {
          430|       drvPath =
             |       ^
          431|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /Users/seclark/development/nixpkgs/lib/customisation.nix:430:7:
          429|     // {
          430|       drvPath =
             |       ^
          431|         assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: driverLink not supported on darwin
```

UPDATE: The error is coming from ~~`choreographer`~~ `ungoogled-chromium` (also happens with `chromium`).

@NixOS/darwin-core do we have chromium stub that could be used on Darwin? Or is there a way to get chromium to build? `python3Packages.kaleido` is used (directly or indirectly) by most of the modern databases. Solving this gets us out of the `sbcl` bind.
