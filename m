From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] brave: re-add, brave-origin: init
Date: Sat, 07 Nov 2026 15:49:37 +0000
Message-ID: <584546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584546
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #584534 to `release-26.05`.

The automated backport failed because #582874 removed `brave` from `pkgs/by-name/br/brave`, and `release-26.05` used the older single-flavor layout. This ports the shared builder from master so both `brave` and `brave-origin` are available, matching the unstable channel. 

`brave-origin` is new to 26.05; 
`brave` is restored after being dropped.

Both packages are restored/updated to 1.99.55, and @bachp is added as a committer maintainer to satisfy the browser maintenance policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).

The `nixpkgs-commit-check` range-diff warning is expected: `release-26.05` needed the shared builder ported from master, and `brave-origin` was never shipped on this branch.

/cc @bachp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584546
base-commit: 17212dea35248145acb68b4c8e3286c5b4847fa9
