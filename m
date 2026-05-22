From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: szurubooru: Package build is broken
Date: Fri, 22 May 2026 02:59:38 +0000
Message-ID: <522895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522895
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`szurubooru` fails to build on the latest NixOS master.

### Steps to reproduce

You can get the error by running the integration test:

```bash
nix-build . -A nixosTests.szurubooru
```

### Expected behaviour

Integration test should pass.

### Screenshots

_No response_

### Relevant log output

```console
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'sqlalchemy':
  sqlalchemy 2.0.49 (/nix/store/agifapip5p3z395xglab57pkriw5qpr5-python3.13-sqlalchemy-2.0.49)
    dependency chain:
      this derivation: /nix/store/55x6292bjpr7dxxjfq6z66l170br7c56-python3.13-alembic-1.14.1
      ...depending on: /nix/store/agifapip5p3z395xglab57pkriw5qpr5-python3.13-sqlalchemy-2.0.49
  sqlalchemy 1.4.54 (/nix/store/vhhsbjy8a28493nffz6zkvrjlzm0260i-python3.13-sqlalchemy-1.3.24)
    dependency chain:
      this derivation: /nix/store/55x6292bjpr7dxxjfq6z66l170br7c56-python3.13-alembic-1.14.1
      ...depending on: /nix/store/nnyac7pb1bav8lxq6c6slz6v9nrsll28-szurubooru-server-2.5-unstable-2025-07-19
      ...depending on: /nix/store/vhhsbjy8a28493nffz6zkvrjlzm0260i-python3.13-sqlalchemy-1.3.24

Package duplicates found in closure, see above. Usually this happens if two packages
depend on different version of the same dependency.
error: Cannot build '/nix/store/5k19ypzjfqhdydma3gar6bib5xpladzy-python3.13-alembic-1.14.1.drv'.
       Reason: builder failed with exit code 1.
error: Cannot build '/nix/store/yn5ilsb0842304fmys0n6zml0x2chxqb-vm-test-run-szurubooru.drv'.
       Reason: 1 dependency failed.
```

### Additional context

This failure happens because szurubooru's pinned `alembic` version
depends on sqlalchemy 2.x, while szurubooru requires sqlalchemy 1.3.
Also, the `sqlalchemy_1_3` derivation actually incorrectly points to the same hash as
`sqlalchemy_1_4`, so the package needs to be fixed as well.

See this commit for the necessary changes to get it working again:
https://github.com/anpandey/nixpkgs/commit/820215fe0318fb20770165949dfa2f309a476219.
sqlalchemy 1.4 uses a really old pytest runner and the only way I could get
around it was by disabling checks. szurubooru itself depends only a small subset
of sqlalchemy functionality (IIRC only what's necessary for postgresql).
Running the service with the patch, everything seems ok.

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.31.4, channels(root): "", nixpkgs: not found

### Notify maintainers

@RatCornu 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522895
