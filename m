From: "GodTamIt" <GodTamIt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mcpelauncher-client: failing to launch on with missing symbols from `libdecor`
Date: Wed, 08 Apr 2026 14:56:04 +0000
Message-ID: <507967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507967
X-GitHub-Login: GodTamIt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When launching `mcpelauncher-client` via `mcpelauncher-ui-qt`, it crashes, so I decided to load it with `LD_DEBUG=libs`.

Here, I'm seeing:

```
     86749:	/nix/store/s2s8dslhhd8amvay1cylbv2gnjf2pwr0-libdecor-0.2.5/lib/libdecor-0.so.0: error: symbol lookup error: undefined symbol: gdk_get_use_xshm (fatal)
     86749:	mcpelauncher-ui-qt: error: symbol lookup error: undefined symbol: gtk_progress_get_type (fatal)
```

### Steps to reproduce

1. Install mcpelauncher
2. Run `LD_DEBUG=libs mcpelauncher-ui-qt`
3. Read logs and notice Minecraft will fail to launch.

### Expected behaviour

It should be able to launch -- this must be a mismatch in expected gtk library symbols (probably due to versions).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/vw0ckvq56dxkyb8bgfkpigsbj957kami-source`

### Notify maintainers

@Aleksanaa @Morxemplum @phanirithvij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507967
