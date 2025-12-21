From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: trinsic-cli
Date: Sun, 21 Dec 2025 18:04:16 +0000
Message-ID: <473041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473041
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build the src attribute

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
✦2 ❮ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs2 {config.allowUnfree = true;}; trinsic-cli' --substituters ""
these 2 derivations will be built:
  /nix/store/smwbmzka3q6knnfrd93mx70zhlb11vz2-trinsic-cli-vendor-1.14.0.tar.gz.drv
  /nix/store/w5g1afjg9rmzcvzxz3p2p6pnncdgnmhw-trinsic-cli-1.14.0.drv
building '/nix/store/smwbmzka3q6knnfrd93mx70zhlb11vz2-trinsic-cli-vendor-1.14.0.tar.gz.drv'...
structuredAttrs is enabled

trying https://github.com/trinsic-id/sdk/releases/download/v1.14.0/trinsic-cli-vendor-1.14.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
```

### Additional context

It seems like this repo has changed a lot, in addition to the release being pulled. Looks like this was last changed nearly 2 years ago. When I look at the repo now: https://github.com/trinsic-id/sdk, I don't see any rust!

Wonder if it makes sense to drop this?

Partially addresses #471645 

### System metadata

N/A

### Notify maintainers

@tmarkovski 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473041
