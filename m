From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Fri, 14 Nov 2025 19:23:55 +0000
Message-ID: <455889.rc2528680435@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2528680435
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -230,100 +241,6 @@ let
> [...]
> -        # * `bcrypt` > 4.0
> -        # * `cryptography` > 40
> -        # See:
> -        # * https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
> -        # * Upstream issue: https://tracker.ceph.com/issues/63529
> -        #   > Python Sub-Interpreter Model Used by ceph-mgr Incompatible With Python Modules Based on PyO3
> -        # * Moved to issue: https://tracker.ceph.com/issues/64213
> -        #   > MGR modules incompatible with later PyO3 versions - PyO3 modules may only be initialized once per interpreter process

Unfortunately still seeing the bcrypt issue via `ceph-mgr`:

```
ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576
```

Encountered this when trying to run the `ceph-single-node` NixOS test via `ceph.passthru.tests.ceph-single-node`. This test times out due to `ceph -s` printing `health: HEALTH_WARN` instead of `health: HEALTH_OK` (`13 mgr modules have failed dependencies`).

Full logs: [ceph-single-node.log](https://github.com/user-attachments/files/23554181/ceph-single-node.log)
