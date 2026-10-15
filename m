From: "flakesonnix" <flakesonnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split maintainer-list.nix into name-based files
Date: Thu, 15 Oct 2026 11:49:06 +0000
Message-ID: <574424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574424
X-GitHub-Login: flakesonnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

Nixpkgs stores all maintainer definitions in a single file:

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

With over 32,000 lines, maintaining this file can become cumbersome. When multiple contributors add or update maintainers at the same time, unrelated changes can cause avoidable merge conflicts.

Nixpkgs already uses a similar organizational approach for packages through `pkgs/by-name`, splitting package definitions into directories based on the first two characters of their names:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

Could we apply the same idea to maintainer definitions?

### Proposed approach

Store each maintainer definition in a separate file, organized by the first two lowercase characters of their handle.

For example:

```text
maintainers/
└── by-name/
    ├── al/
    │   ├── alice.nix
    │   └── alex.nix
    └── fl/
        └── flakesonnix.nix
```

The existing `lib.maintainers` interface should remain compatible with existing package definitions. The individual files could be collected into the existing attribute set.

### Benefits

- **Fewer merge conflicts:** Contributors adding different maintainers would modify separate files.
- **Easier maintenance:** Individual maintainer definitions would be easier to find, review and edit.
- **Consistency:** This would follow an organizational pattern already used by Nixpkgs.

### Things to consider

- How to construct `lib.maintainers` without introducing unnecessary evaluation overhead.
- How existing scripts, tests and contributor documentation would be affected.
- How unusual handles should be mapped to directory prefixes.
- Whether the migration should happen all at once or incrementally.

### Question

Would this restructuring be worth exploring, or are there technical reasons why keeping all maintainer definitions in a single file is preferable?

The primary goal is to improve maintainability and reduce merge conflicts, not to assume a performance improvement without measurements.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574424
