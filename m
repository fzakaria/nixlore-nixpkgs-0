From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 19 Jun 2026 18:24:04 +0000
Message-ID: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows setting `meta.problems.removal` (which gives a warning by default) on Nixpkgs packages, while also preventing Nixpkgs from depending on packages that have a removal or deprecated problem.

This is implemented by doing more or less the same thing that `aliases.nix` does: Making such packages internally unavailable from the Nixpkgs evaluation, meaning they can't be used as dependencies anymore.

Best reviewed commit-by-commit

Closes https://github.com/NixOS/nixpkgs/issues/523712

## Things done
- [x] Tested by (packages were chosen to be in the first eval chunk, which is used with `quickTest`)
  - Adding `meta.problems.removal.message = "...";` to `pkgs.CuboCore.coregarage`
  - Successfully running `nix-build ci -A eval.singleSystem --arg quickTest true`
  - Adding `CuboCore.coregarage` as a dependency to `pkgs.OVMF`
  - Expectedly fail to run `nix-build ci -A eval.singleSystem --arg quickTest true`, with the following error message:
    ```
    error: evaluation aborted with the following error message: 'CuboCore.coregarage is disallowed from being used within Nixpkgs, because it has certain meta.problems whose kinds are disallowed: {
      removal = {
        kind = "removal";
        message = "is removed";
      };
    }'
    ```
- [x] What if another problem kind were to give warnings, while internal use in Nixpkgs is allowed? What if another problem kind were internally disallowed in Nixpkgs but it doesn't give any warnings? What if we change the level of a problem in config.nix? Just think this through, might not need changes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533376
base-commit: 713071d559bfd859220057cae66256c2ac2f5536
