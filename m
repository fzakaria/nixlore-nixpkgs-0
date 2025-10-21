From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lib/attrsets: filterAttrsRecursive doen't recurse on lists attr contents
Date: Tue, 21 Oct 2025 07:08:01 +0000
Message-ID: <454108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454108
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

filterAttrsRecursive doesn't recurse on lists contents. While it's not really a bug, I find it counter intuitive.

### Steps to reproduce

```nix
lib.attrsets.filterAttrsRecursive (_: value: value != null && value != {} && value != []) {
  value = [ { a = null; } { b = true; } { c = null; } ];
  other = null;
};
```

Results in:

```nix
{
  value = [ { a = null; } { b = true; } { c = null; } ];
};
```

### Expected behaviour

It should results in `{ value = [ { b = true; } ]; };`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

filterAttrsRecursive is straightforward. It recurse on `attr` contents.
There are cases where an attr content can be a mix of attrs and lists of attrs or even lists of contents.

It would be nice for Nix to provide a function that recurse on both attrs and lists contents.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-44-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/store/jfmah08yi9y8m4g3qs0lbw2ybkx9g7r7-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454108
