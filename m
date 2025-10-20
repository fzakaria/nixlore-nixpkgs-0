From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prettier: adds lots of junk to Nix profile
Date: Mon, 20 Oct 2025 17:28:26 +0000
Message-ID: <453920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453920
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I install Prettier on my system, under my `~/.nix-profile`, which is supposed to have broad top-level subdirectories such as `bin`, `lib`, `include`, `share`, etc., the following 15 files are all added:

```
doc.d.ts  
doc.js  
doc.mjs  
index.cjs  
index.d.ts  
index.mjs  
internal  
LICENSE  
package.json  
plugins  
README.md  
standalone.d.ts  
standalone.js  
standalone.mjs  
THIRD-PARTY-NOTICES.md
```

Most of these aren't likely needed, and are certainly out of place.

In #412589, Prettier was moved from being under `nodePackages` to being top-level, and has its own custom install script.  During the install, the entire `dist/` subdirectory is recursively copied to the store root:
https://github.com/NixOS/nixpkgs/pull/412589/files#diff-8d6ccd0e83e0b8b52770e045ea851f1e315e4cde183424c6630054573c1d2f22R41

I don't understand why this can't simply use `buildNodePackage` instead of a lot of complex custom code for this one Node package, but maybe there's a reason.  But it should be more judicious in what it copies, and/or do the same thing as `buildNodePackage` and place things under proper directories.

Note that in that PR thread, there is a complaint about the consequences of this (https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954278684), presumably because another package does the same thing, creating a conflict as both add a `README.md`.  This problem was "solved" with a workaround which deleted the two conflicting files post-install.  But the correct solution would be to not put all this here in the first place.

### Steps to reproduce

`nix-env -iA nixpkgs.prettier` or similar.

### Expected behaviour

Prettier files are sorted under the usual directories.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I don't know if there is a specific policy that packages shouldn't dump masses of files at the top level, but there should be.  I've noticed other packages do this (e.g., Lua rocks installs put `*-rocks` files there), and it has the potential to create a minefield of sudden problems.

### System metadata

Probably not relevant but,
 
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.41+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jn20lhs4xvlvi0xz334l518pn36gfphv-nixpkgs/nixpkgs`

### Notify maintainers

@l0b0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/453920
