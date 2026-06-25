From: "MultiCoreNop" <MultiCoreNop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logseq
Date: Thu, 25 Jun 2026 09:22:19 +0000
Message-ID: <535206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535206
X-GitHub-Login: MultiCoreNop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`NIXPKGS_ALLOW_INSECURE=1 nix run --impure  "github:nixos/nixpkgs/nixos-26.05#logseq"`
hangs after a couple of minutes (and won't finish even if given 2hrs)


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
it typically ends here:

logseq> ------ WARNING #4 - :infer-warning ---------------------------------------------
logseq>  File: /nix/store/0gxnv0n5wkicm44k27niqr99zxhxig2c-source/src/cljs_time/internal/unparse.cljs:126:15
logseq> --------------------------------------------------------------------------------
logseq>  123 | (defn unparse-timezone []
logseq>  124 |   (fn [s d]
logseq>  125 |     (if (instance? UtcDateTime d)
logseq>  126 |       [(str s (.getTimezoneOffsetString d)) d]
logseq> ---------------------^----------------------------------------------------------
logseq>  Cannot infer target type in expression (. d getTimezoneOffsetString)
logseq> --------------------------------------------------------------------------------
logseq>  127 |       [s d])))
logseq>  128 |
logseq>  129 | (defn unparse-ordinal-suffix [getter]
logseq>  130 |   (fn [s d]
logseq> --------------------------------------------------------------------------------
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ electron-forge package

logseq>   [
logseq>   3
logseq>   2
logseq>   m
logseq>   ✔
logseq>
logseq>   [
logseq>   3
logseq>   9m
logseq>   C
logseq>   h
logseq>   e
logseq>   c
logseq>   k
logseq>   i
logseq>   n
logseq>   g
logseq>   y
logseq>   o
logseq>   u
logseq>   r
logseq>   s
logseq>   y
logseq>   s
logseq>   t
logseq>   e
logseq>   m

logseq>   m
logseq>   2m
logseq>   m
logseq>   2m
logseq>   m
logseq>   2m  i
logseq>   o
logseq>   n
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`


### Notify maintainers

@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535206
