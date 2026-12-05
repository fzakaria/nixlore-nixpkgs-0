From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jc: 1.26.0 -> 1.26.3
Date: Sat, 05 Dec 2026 07:09:53 +0000
Message-ID: <575810.r6201271389@nixpkgs.nixlore.dev>
In-Reply-To: <575810@nixpkgs.nixlore.dev>
References: <575810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575810#pullrequestreview-6201271389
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
- The package builds on `x86_64-linux`.
  ```shell
  nix-build -A python3Packages.jc https://github.com/r-ryantm/nixpkgs/archive/da234cdbc62d3746c4114bd567b541affe5e571d.tar.gz
  ```
- The software works:
  - Created a shell with `python3Packages.jc`:
    ```nix
    pkgs.python3.withPackages(ps: [ ps.jc ])
    ```
  - Run command:
    ```shell
    curl --head https://example.com | jc --curl-head | jq
    ```
https://github.com/user-attachments/assets/5fbc4c88-8e3b-4265-b5af-0ef03006d252

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
