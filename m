From: "66-firebat" <66-firebat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_22
Date: Mon, 21 Sep 2026 22:38:48 +0000
Message-ID: <565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565667
X-GitHub-Login: 66-firebat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Primary issue is that "nodejs: `zerocallusedregs` hardening breaks `node-addon-require-builtin` (DeepSeek Harness fails to start)".

Hello @aduh95, I'm updating the deepseek-harness and I noticed that the most recent version of the harness has the following issue:

`node-addon-require-builtin` (a native Node-API addon used by DeepSeek Harness`@deepseek-ai/dsh`, and by the `esplus`/`pi` ecosystem) performs runtimeintrospection of the Node.js binary: it locates`node::PrincipalRealm::builtin_module_require()` and decodes its machine codeto find the `this->field` accessor offset. This works with the official Node.js release binaries, but **fails with every nixpkgs-built Node.js**, causing
DeepSeek Harness to abort at boot:

```
dsh: host preparation failed: node-addon-require-builtin unsupported: Unsupported/no-getter (x64 sysv getter is not a recognized this->field accessor ...)
```

DeepSeek Harness 0.1.6-alpha.2 (and any consumer of`node-addon-require-builtin`) cannot start on NixOS / nix-built Node, while working fine on the official Node distribution. This is a runtime compatibility regression introduced by nixpkgs' build flags, not by theaddon's own source.

I was wondering if the fix is as simple as building the  `nodejs` with `hardeningDisable = [ "zerocallusedregs" ]`  (or otherwise match the official Node build flags), so the binary layout matches the official distribution that native tooling is tested against. My questions is, will this present a security vulnerability? Thanks in advance for your time and clarification!

### Steps to reproduce

With nixpkgs `nodejs` on `PATH` (22.22.2 / 22.23.2 / 24.15.0 all reproduce):

```sh
mkdir repro && cd repro && npm init -y
npm install node-addon-require-builtin@0.1.6
node -e 'require("node-addon-require-builtin").requireBuiltin("fs")'
```

Actual (nix-built node, all versions):

```
Error: node-addon-require-builtin unsupported: Unsupported/no-getter
(x64 sysv getter is not a recognized this->field accessor
 (wide-window retry: x64 sysv getter is not a recognized this->field accessor))
```

### Expected behaviour

Expected (official node, e.g. nodejs.org `v24.15.0`): the call succeeds and returns Node's `fs` module.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260914.efe6f07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/niycx1744bsqh1l7ywb8xdpnv96695xi-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/565667
