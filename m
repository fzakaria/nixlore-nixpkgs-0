From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix: `nix-shell` changes `umask`
Date: Wed, 18 Feb 2026 20:08:50 +0000
Message-ID: <491853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491853
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After #464322 and #479119 were finished, I was finally able to have all user processes on my NixOS system use `0077` instead of `0022` as their `umask`. At least, so I thought. Today I spotted newly generated files with `rwxr--r--` permissions. It seems that `nix-shell` is the culprit. This can be demonstrated by running `nix-shell --run umask`, which outputs `0022`.

I find it quite concerning that `nix-shell` silently changes the `umask` to a more permissive one, thus potentially leaking sensitive data. I’m kindly asking for a fix here, but I would also be interested in a workaround that is effective with the present version of NixOS and Nixpkgs.

### Steps to reproduce

Set up an up-to-date NixOS 25.11 system with in particular the following settings:
```
security =
  {
    pam.enableUMask = true;
    loginDefs.settings.UMASK = "077";
  };
```
Then run `nix-shell --run umask`.

### Expected behaviour

`0077` is output.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.6074.fa56d7d6de78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/jyqf4h6n1wm7kg3qrc5njvvgzkn1m2j5-nixos-25.11/nixos`
```

### Notify maintainers

@Artturin @philiptaron @lovesegfault @edolstra @Mic92 @tomberek @roberth @Ericson2314

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491853
