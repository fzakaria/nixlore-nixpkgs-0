From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] durdraw: init at 0.29.0
Date: Tue, 05 May 2026 19:48:23 +0000
Message-ID: <501816.c4382472474@nixpkgs.nixlore.dev>
In-Reply-To: <501816@nixpkgs.nixlore.dev>
References: <501816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501816#issuecomment-4382472474
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM, but you need to rebase (not merge) on master and address this eval error:

```
error:
       … while evaluating the attribute 'drvPath'
         at /home/pbsds/.cache/nixpkgs-review/pr-501816/nixpkgs/lib/customisation.nix:428:7:
          427|     // {
          428|       drvPath =
             |       ^
          429|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: buildPythonPackage: Deprecated flag pytestFlagsArray found at /home/pbsds/.cache/nixpkgs-review/pr-501816/nixpkgs/pkgs/by-name/du/durdraw/package.nix:39
         Use pytestFlags or (enabled|disabled)(TestPaths|Tests|TestMarks) instead.
```
