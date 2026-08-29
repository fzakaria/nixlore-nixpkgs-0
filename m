From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: package npm_12 independently from Node.js
Date: Sat, 29 Aug 2026 09:44:16 +0000
Message-ID: <557649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557649
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

npm

### Upstream version

12.0.2

### Nixpkgs version

11.17.0

### Changelog

https://github.com/npm/cli/blob/latest/CHANGELOG.md

### Additional context

Currently, npm in nixpkgs is provided as an output of the corresponding Node.js package, so the available npm version follows the version bundled by Node.js upstream.

This can make it difficult to use a newer npm release independently. [npm 12 will not be included in Node.js 26](https://github.com/nodejs/Release/issues/1161#issuecomment-5280655481). Consequently, npm 12 will not be available in nixpkgs until [Node.js 27 is released (ETA: May 2027)](https://nodejs.org/en/about/previous-releases#release-schedule). This is particularly relevant because npm 12 includes important updates (e.g. `allow-scripts` related security config, stable linked install strategy).

Would it make sense to provide npm as a standalone package (for example, `npm_12` or `npm_latest`) that can be used together with `nodejs-slim`?

A possible use case would be:

```nix
packages = [
  pkgs.nodejs-slim_26
  pkgs.npm_12
];
```


### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557649
