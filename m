From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kapacitor
Date: Thu, 18 Dec 2025 17:56:39 +0000
Message-ID: <472122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472122
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

kapacitor has the same `source` issue that influxdb2 had [here](https://github.com/NixOS/nixpkgs/pull/468444). We should fix it. I could just apply the same fix as influxdb2 but that feels morally wrong. We're maintaining two separate versions of `libflux`. As discussed in the PR, we should separate out `libflux` into a separate derivation and depend on that derivation for both influxdb and kapacitor. This get us (1) not having to maintain two very similar `libflux` derivations and (2) making overriding `libflux` possible using finalAttrs.

The question becomes: how do we maintain two versions of the same package (since the rev/tags are different). I'm not 100% sure how to do this (or what is considered idiomatic here in nixpkgs), which is why I haven't opened a PR. If someone has suggestions for me to proceed (or wants to do this themselves), please comment! I will get around to searching around nixpkgs for other packages where this has already been done, but I haven't yet. Just wanted to flag this before I forget about it.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
I should grab this, will update later
```

### Additional context

_No response_

### System metadata

I should grab this, will update later

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472122
