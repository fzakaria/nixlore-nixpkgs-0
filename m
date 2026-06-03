From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-commitsigs: drop
Date: Wed, 03 Jun 2026 23:09:05 +0000
Message-ID: <513487.c4617449695@nixpkgs.nixlore.dev>
In-Reply-To: <513487@nixpkgs.nixlore.dev>
References: <513487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513487#issuecomment-4617449695
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity: there's no failing hydra build because it doesn't even eval!

```
error:
       … in the condition of the assert statement
         at /home/m/nixpkgs/.worktree/release-25.11/lib/customisation.nix:430:9:
          429|       drvPath =
          430|         assert condition;
             |         ^
          431|         drv.drvPath;

       … in the right operand of the OR (||) operator
         at /home/m/nixpkgs/.worktree/release-25.11/pkgs/development/interpreters/python/passthrufun.nix:46:17:
           45|                 valid value
           46|                 || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."
             |                 ^
           47|               ) { } value

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: hg-commitsigs should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
