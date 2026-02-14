From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flood: ENOENT on startup
Date: Sat, 14 Feb 2026 17:21:14 +0000
Message-ID: <490449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490449
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Starting flood 4.12.2 on nixpkgs triggers an immediate ENOENT on `lib/node_modules/flood/dist/static/logo.svg`.
The file is not present in my nix store.

### Steps to reproduce

Start flood

### Expected behaviour

Flood should be able to start

### Screenshots

_No response_

### Relevant log output

```console
Feb 14 18:10:22 alastor flood[3853566]: {"level":60,"time":"2026-02-14T17:10:22.169Z","pid":3853566,"hostname":"alastor","name":"flood:start","error":{"errno":-2,"code":"ENOENT","syscall":"open","path":"/nix/store/g5k0sj4l2x1pnxm9injwkc6mi9gmxc2d-flood-4.12.2/lib/node_modules/flood/dist/static/logo.svg"},"msg":"Failed to start Flood"}
```

### Additional context

Some assets are present, but not the logo.svg neither the static folder

```
➜  ~ ls /nix/store/g5k0sj4l2x1pnxm9injwkc6mi9gmxc2d-flood-4.12.2/lib/node_modules/flood/dist/                                                                                                                        
assets  index.js
➜  ~ ls /nix/store/g5k0sj4l2x1pnxm9injwkc6mi9gmxc2d-flood-4.12.2/lib/node_modules/flood/dist/assets/                                                                                                                 
favicon.ico  icon_128x128.png  icon_192x192.png  icon_256x256.png  icon_384x384.png  icon_512x512.png  icon_96x96.png  icon_maskable_180x180.png  icon_maskable.png  icon.svg  index.html  manifest.json  static
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05, 26.05pre945868.a82ccc39b39b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(govanify): `""`
 - channels(root): `"agenix, apple-silicon-support, home-manager, musnix, nixos, nixos-mailserver"`
 - nixpkgs: `/nix/store/an6cmfs39if1l4w2497xfcjgfhjd21jk-nixos/nixos`


### Notify maintainers

@thiagokokada @winterqt @ners 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490449
