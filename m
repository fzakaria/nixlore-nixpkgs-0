From: "dmitry-krasilnikov" <dmitry-krasilnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mob: voice notification does not work on x86_64-linux
Date: Thu, 08 Jan 2026 16:27:25 +0000
Message-ID: <478125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478125
X-GitHub-Login: dmitry-krasilnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using the mob command with a timer, there's no voice notification when the timer expires.

### Steps to reproduce

`mob timer 1`

### Expected behaviour

There should be a voice notification saying "mob next" when the timer finishes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

By default, after the installation, `mob config` command shows that the voice notification is configured to use `espeak` package with a "mob next" message:

```
MOB_VOICE_COMMAND="/nix/store/nymvf8n65lghdc7isx2hb90x660k00zr-espeak-ng-1.52.0.1-unstable-2025-09-09/bin/espeak"
MOB_VOICE_MESSAGE="mob next"
```

The issue, if I'm not mistaken, is that the binary name for `espeak` package is `espeak-ng`. I could confirm this by  manually setting the voice command in `~/.mob` file:
```
MOB_VOICE_COMMAND="/nix/store/nymvf8n65lghdc7isx2hb90x660k00zr-espeak-ng-1.52.0.1-unstable-2025-09-09/bin/espeak-ng"
```

I believe that's the relevant line of code: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mo/mob/package.nix#L37

# Not directly related to the bug

I must also mention that even with that change, I could only hear the first word "mob" and not the full sentence "mob next". Testing the command on its own:
```
/nix/store/nymvf8n65lghdc7isx2hb90x660k00zr-espeak-ng-1.52.0.1-unstable-2025-09-09/bin/espeak-ng "mob next"
```
clearly produces the full sentence "mob next". At the same time, the textual notification spells out "mob next" correctly out of the box.

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gjikaah2apy6s1h03jcyw2fqd11j0nw1-nix-info
copying path '/nix/store/gjikaah2apy6s1h03jcyw2fqd11j0nw1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/a47in4d39ig0vxdv8p3lsxbllpl1vvny-source`

### Notify maintainers

@ericdallo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478125
