From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Sun, 15 Feb 2026 19:54:11 +0000
Message-ID: <482512.c3905078683@nixpkgs.nixlore.dev>
In-Reply-To: <482512@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#issuecomment-3905078683
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should not have been merged whilst the `traefik.tests` continued to fail, and was not updated in line with the module change.

```
nix-build -A traefik.tests
error:
       … while evaluating the attribute 'drvPath'
         at /home/matthew/git/nixpkgs/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.traefik.system.build.toplevel':

       … while evaluating definitions from `/home/matthew/git/nixpkgs/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - 'services.traefik.dynamic.files' requires the dynamic file provider to be set
       to a directory. Please set a path for 'services.traefik.dynamic.dir'.
```
