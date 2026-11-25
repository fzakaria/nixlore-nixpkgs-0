From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-testmon: 2.2.0 -> 2.4.1
Date: Wed, 25 Nov 2026 04:38:02 +0000
Message-ID: <581618.r6051930830@nixpkgs.nixlore.dev>
In-Reply-To: <581618@nixpkgs.nixlore.dev>
References: <581618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581618#pullrequestreview-6051930830
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds.
  ```shell
  nix-build -A python3Packages.pytest-testmon https://github.com/r-ryantm/nixpkgs/archive/a8dea443a8bd4f146e1646f15bf00ec4258b72e6.tar.gz
  ```
- The software works:
  - Created a shell with `python3Packages.pytest` and `python3Packages.pytest-testmon`:
    ```nix
    pkgs.python3.withPackages(ps: [
      ps.pytest
      ps.pytest-testmon
    ])
    ```
  - Run command:
    ```shell
    pytest --testmon
    ```

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
