From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_Forgejo_v13.0.1_=E2=86=92_v13.0.2?=
Date: Sun, 26 Oct 2025 04:21:22 +0000
Message-ID: <455715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455715
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

forgejo

### Upstream version

v13.0.2 & v11.0.7

### Nixpkgs version

v13.0.1 & v11.0.6

### Changelog

https://codeberg.org/forgejo/forgejo/milestone/29156 & https://codeberg.org/forgejo/forgejo/milestone/27340

### Additional context

Forgejo v13.0.2 and LTS v11.0.7 are security releases with [critical security updates](https://codeberg.org/forgejo/security-announcements/issues/43).  These releases are *just* being published as I'm creating this issue; tags not yet available, the full security release notes not yet available, but both should be completed within a few hours.

The security releases prefer using Go 1.25 if available, but provide a Go 1.24 build capability as well with minor (very unlikely to affect users) backwards compatibility changes.  This will also be documented in more detail in the security release notes, and can be patched in-place by adding to `forgejo/generic.nix`:

```
prePatch = ''
  substituteInPlace go.mod \
    --replace-warn "go 1.25.0" "go 1.24.0"
'';
```

I just finished work on authoring these security releases for Forgejo, and wanted to share the note about the Go replacement so as to minimize frustration as someone attempts to incorporate this release.

### Notify maintainers

@emilylange @urandom @bendlas @adamcstephens @marie @pyrox0 @tebriel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455715
