From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karakeep: tries (and fails) to write to image cache directory in /nix/store/
Date: Tue, 16 Dec 2025 15:47:40 +0000
Message-ID: <471389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471389
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Old Stable (25.05)

### Describe the bug

Karakeep uses next/image, which tries to write cached images to a path like `/nix/store/HASH-karakeep-0.24.1/lib/karakeep/apps/web/.next/standalone/apps/web/.next/cache` which obviously fails with:

Failed to write image to cache evA89rbpJNk0+KMDvG89QmjtY1Mg6Y6JDEUl7njLnTI= Error: ENOENT: no such file or directory, mkdir...

this appears to be a long standing issue with the module:
- https://github.com/vercel/next.js/discussions/38066
- https://github.com/vercel/next.js/discussions/58864
- https://github.com/vercel/next.js/issues/10111

I did find some precedence for fixing this issue: https://github.com/NixOS/nixpkgs/blob/c86ecd62d9ec163e4dc93e960ff7cd96f956ae9f/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix#L68

This fix seems to work for me, though i did have to manually create and `chown` the `/var/cache/karakeep` directory.

```
nixpkgs.overlays = [(final: prev: {
  karakeep = (prev.karakeep.overrideAttrs (old: {
    postFixup = ''
      ${old.postFixup}
      ln -vs /var/cache/karakeep $out/lib/karakeep/apps/web/.next/standalone/apps/web/.next/cache
    '';
  }));
})];
```


### Steps to reproduce

Nothing special, just enable the Karakeep module.

### Expected behaviour

Karakeep is able to write cached images without issue.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.813613.d02bcc33948c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/6yh6nw78qg7ashbn08ci4n2jhmry5srl-nixos-25.05/nixos`

### Notify maintainers

@three 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471389
