From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt-dlp: will be broken soon
Date: Fri, 24 Oct 2025 16:29:04 +0000
Message-ID: <455290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455290
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Upstream announcement: https://github.com/yt-dlp/yt-dlp/issues/14404

yt-dlp will require deno to be built from source. They will package yt-dlp with a javascript solver ([-yt-dlp-ejs](https://github.com/yt-dlp/ejs)) to help yt-dlp perform the proof-of-work checks that youtube has implemented in order to automatically download a youtube video. As it turns out, the officially supported runtime for this is deno. Fetching dependencies for deno isn't possible in-tree yet (though it's being worked on: https://github.com/NixOS/nixpkgs/pull/453904), so we'd need to either:

1. Replace yt-dlp with a binary package
2. Try to patch in a [binary release](https://github.com/yt-dlp/ejs/releases/latest) or [pypi wheel](https://pypi.org/project/yt-dlp-ejs/) of ejs into the source build
3. Try to use `fetchNpmDeps` with the package.json (although lockfile is uncommitted, which we can ask upstream to do so I guess, or `cp` it in `postPatch`), then try to make deno use that offline cache
4. Hope a `fetchDenoDeps` can get reasonably (and with a stable output hash, which from my experience is hard with deno) implemented before yt-dlp releases with the new ejs engine (upstream PR: https://github.com/yt-dlp/yt-dlp/pull/14157)

Related: https://github.com/yt-dlp/yt-dlp/issues/14680

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Friendly ping to @25huizengek1 and @aMOPel, you guys might be interested in this.

### System metadata

N/A

### Notify maintainers

@SuperSandro2000 @FlameFlag

(just a heads-up, hope this helps)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455290
