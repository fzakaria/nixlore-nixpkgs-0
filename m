From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Optional package grouping
Date: Tue, 25 Aug 2026 16:27:07 +0000
Message-ID: <556446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556446
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we don't have much to go on when trying to find packages by **what they are for:** the package name is often an abbreviation or unique name unrelated to what it is used for, and the description might not contain the exact word users are searching for. This could be improved by introducing some way to mark packages as belonging to one or more of a set of predefined groups.

## Existing implementations

Can we reuse some existing metadata field name and values? I've evaluated a handful of existing schemas based the following criteria:

- Is the list of values long enough to be useful for us?
- Is there some way to define a hierarchy, such that it would be easy to implement and search for both large and small categories, without overwhelming users with a giant flat list of options?
- Would the term be clear and unambiguous within the context of nixpkgs?

The results:

- SPDX has 29 ["purposes"](https://spdx.github.io/spdx-spec/v3.0.1/model/Software/Vocabularies/SoftwarePurpose/) **without** a hierarchy.
- Python has 895 ["classifiers"](https://pypi.org/classifiers/) in a hierarchy.
- Cargo has 104 ["categories"](https://crates.io/category_slugs) in a hierarchy.
- Debian has 742 ["tags"](https://packages.debian.org/about/debtags) in a hierarchy. "tags" is an unfortunate word, since in contemporary software this is most often used for free-form strings rather than a fixed set of values.

Overall:

- Python has the most values, but a lot of them are probably Python-specific.
- Debian probably has the most _relevant_ values, but a bad name for them.

We could use the values from Debian with a different word as the attribute name, for clarity.

## Implementation

The field itself could be defined as an attrset with a mandatory string property to provide free-text details, for example `description`. We can implement a hierarchy of values by nesting these attrsets.

In a package, we could then set `meta.TERM = [lib.PLURAL_TERM.ENTRY];`. For example, if we ended up using the Python name and Debian values, the jujutsu package (a version control command line interface) would have something like the following:

```
meta.classifiers = [
  lib.classifiers.worksWith.vcs
  lib.classifiers.interface.commandline
];`
```

With this, implementing type filtering would become possible.

## Other

Packages in nixpkgs used to be classified by their position in the `pkgs` hierarchy. That is deprecated, and only provides one keyword per package.

[@bryanhonof suggested something similar for flakes](https://github.com/NixOS/rfcs/pull/105/changes).

[I looked into whether this should be a [Nix RFC](https://github.com/NixOS/rfcs#when-this-process-is-followed), but an optional metadata field doesn't feel like it fits the "substantial" change mentioned there. Please let me know if this should be an RFC instead.]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556446
