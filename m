From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/adguardhome: refactor module for maintainability and less bugs
Date: Mon, 28 Sep 2026 13:06:22 +0000
Message-ID: <567867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567867
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first tried the module, I ran into https://github.com/NixOS/nixpkgs/issues/382926 then read the module and test code, I was surprised.

In the test there's a `nullConf` and an `emptyConf`, it's not intuitive that the module allows `settings` to be `null` and that it distinguishes between `{ }` and `null`.
I think it should only allow attrsets and handle default values and mutable configs in a better way.

Is there a need to keep compatibility with older schema versions for years?
If no, I'd deprecate using the module with a schema version older than 23 which will simplify the module.

What about preferring upstream's settings format instead of partially defining our own?
I've glanced at the git history and `port`/`host` was declared first then `settings` was only added later, now we could make `settings` the primary.
It would simplify the nix code by not having to merge `port`/`host` with `settings` and not having to add an assertion that disallows setting some options in `settings`.
Users could refer to upstream docs and set the `port`/`host` via `settings`.

The module and the test doesn't list any maintainers, are these maintainerless or maintained by the same people as the package?
CC @numkem @iagocq @rhoriguchi @Golbinex 

I'd be happy to implement these myself and get more involved with the module, but first I'd love to get some feedback from existing maintainers :)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567867
