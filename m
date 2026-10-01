From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: Victoriametrics to use CGO again
Date: Thu, 01 Oct 2026 14:01:01 +0000
Message-ID: <569038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569038
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

victoriametrics

### Upstream version

1.153

### Nixpkgs version

1.152

### Changelog

_No response_

### Additional context

I got bit by the [1.153 zstd go decompression failure that victoriametrics](https://github.com/VictoriaMetrics/VictoriaMetrics/issues/11683) has, but for arm64 and amd64 it should have not failed, because it should've been using CGO (if we're trying to follow upstream's behavior that is.)

According to upstream: https://github.com/VictoriaMetrics/VictoriaMetrics/commit/548b604873cdf94865d485422817b91b04536484

Once upon a time it got disabled https://github.com/NixOS/nixpkgs/pull/461921, so this request is to re-enable it, since the [required commit has been landed.](https://github.com/NixOS/nixpkgs/commit/ce37d84094757a3bd7d244144c3edc63de5ce5ee)

I did have a clanker help me figure out why my victoriametrics was dead this morning, and I asked it to dig in a bit more based on the comment from victoriametrics that arm64 and amd64 should not have been affected.


If we don't want to follow upstreams behavior on purpose, that's cool too, I just saw the disparity in behavior and thought I'd bring it up!

Thanks!

### Notify maintainers

@yorickvP @leona-ya @Shawn8901 @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569038
