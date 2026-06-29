From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?fetchpijul:_=E2=80=9CChannel_not_found=E2=80=9D?=
Date: Mon, 29 Jun 2026 05:56:32 +0000
Message-ID: <536546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536546
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

No matter how I call `fetchpijul`, I get a “Channel not found” error.

### Steps to reproduce

Running this on the command line works fine:
``` bash
pijul clone --channel "main" "https://nest.pijul.com/sellout/vc-pijul" "mep"
```
But when I have 
``` nix
pkgs.fetchpijul {
  url = "https://nest.pijul.com/sellout/vc-pijul";
  hash = "";
};
```
I get
```
> Repository created at /nix/store/5shzqaf0c9229jvj1gljxhv97cxhmrz7-fetchpijul
> Error: Channel not found
> Error: couldn’t clone remote from any mirror
```
I’ve tried adding `channel = "main";` explicitly, as well as adding the `url` as an entry in `mirrors`, but no luck. Since I didn’t have any other channels to try on that repo, I tried another
```
pkgs.fetchpijul {
  url = "https://nest.pijul.com/pijul/thrussh";
  channel = "tokio-0.2";
  hash = "";
};
```
but the same problem.

This all works fine in Nixpkgs 25.11, but broke when I upgraded.

### Expected behaviour

The relevant repo should be cloned from the Pijul Nest.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.20260325.d644f95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(greg): `""`
 - nixpkgs: `/nix/store/g8wyw7dw0wzs24w9ivg4l9cz7j5156pi-source`
-----
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `""`
 - channels(greg): `""`
 - nixpkgs: `/nix/store/ycdgnwl6vkhmj8gabhxr7mrdqlc85r9f-source`



### Notify maintainers

@bennofs

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536546
