From: "Scarletto" <Scarletto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `permittedInsecureDependencies`: a package-scoped version of `permittedInsecurePackages`
Date: Tue, 27 Oct 2026 18:33:19 +0000
Message-ID: <579749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579749
X-GitHub-Login: Scarletto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Background
As an active Zotero user, I have felt the impact of the 2+ week downtime of the program, and have thus been watching the discussions in the related PRs (#572466, #569006).

As I see it, the options discussed could be summarized as:
1. Build Zotero with an insecure version of Firefox marked as known-vulnerable, pushing users towards including it through the use of `permittedInsecurePackages`, and therefore having an insecure package enabled and usable as dependency system-wide.
2. Build Zotero + Firefox from scratch, limiting the scope of the insecure Firefox at the cost of very high build times.

Frankly, neither of these options was good, but keeping the package unavailable for longer was also not an adequate solution. I believe a new nixpkgs feature can make these situations significantly less complex to navigate by maintainers, and can moreover increase end user control and empower conscious decision-making regarding insecure packages and dependencies.

### Rationale
Currently, insecure packages can be globally whitelisted through `permittedInsecurePackages`. I believe this systems falls short when considering dependencies. My main gripes with the system:
1. If a user allows an insecure package in order to use it directly, it can then be used as a dependency for a package without that user's knowledge or explicit consent.
2. If a user allows an insecure dependency with the intent of supporting one specific package, it can be used as dependency for another package without that user's knowledge or explicit consent.

These rules would be adequate if a package would automatically be, as a whole, considered unsafe if any of its dependencies were unsafe. This is not the case within nixpkgs, as is demonstrated with the current Zotero solution; the Firefox ESR 140.17 dependency is marked as known-vulnerable as it is EOL, but Zotero itself is not.

This leads to a user not always being aware about which packages have known-vulnerable dependencies and which do not. A user currently also has no access to a narrowly-scoped "disallow unless specified otherwise" alternative for insecure dependencies that is as simple to use as `permittedInsecurePackages`, encouraging this global-allow behavior. An additional side-effect is that a user is not automatically informed if the insecure override is not longer needed (i.e. Zotero is updated and the Firefox version gets updated alongside it).

### Feature request

1. Add a package-scoped `permittedInsecureDependencies` option which allows an insecure package _only_ as a dependency during the build of that specific package. Multiple packages using the same insecure dependency would then both need that one dependency specified in their separate `permittedInsecureDependencies`.
2. Prevent `permittedInsecurePackages` from affecting dependencies. Adding a package to `permittedInsecurePackages` should only allow that package to be used on its own, not as a dependency.
3. Inform the user about outdated insecure dependencies. If a package no longer builds using an insecure dependency, the user should be instructed to remove the exception from the package in their config. That way, they can make the conscious choice to allow an insecure dependency again, should the need arise.

_PS: an analogous argument could be made for `permittedUnfreePackages`._


### Is this issue important to you?
Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579749
