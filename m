From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/nix `buildMachines.speedFactor` relative to localhost
Date: Fri, 10 Oct 2025 15:21:25 +0000
Message-ID: <450705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450705
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the proposed module

I have configured `nix.buildMachines` to enable building on some remote builders. These machines are better in every way than my local machine: More CPUs, more and faster RAM, more storage, lower network latency, and faster network speed. So I'd like for my machine to use them as much as possible, _without_ disabling local builds completely (`--max-jobs 0`). This does not seem to be possible. I can configure max local jobs, but that's not the same - I want to use the local machine to build if and only if the remote builders all run out of capacity. This way I can utilize the remote builders more effectively, speed up builds, and have a more responsive local machine while the build is happening.

One possible solution would be to use a `speedFactor` baseline of (for example) 1000 as being equivalent to the local machine. That way, if I have configured build machine A with `speedFactor = 2000` and machine B with `speedFactor = 500`, a big build would run like this:

1. Machine A (highest speed factor) starts building everything it can.
2. Localhost (intermediate speed factor) starts building everything it can.
3. Machine B (lowest speed factor) starts building everything it can.

### Additional context

_No response_

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450705
