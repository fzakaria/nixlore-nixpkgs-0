From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich-public-proxy: doesn't seem to respect `.settings`
Date: Wed, 30 Jul 2025 17:47:30 +0000
Message-ID: <429654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429654
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

TL;DR: I set the following:
```nix
services.immich-public-proxy.settings = {
  allowDownloadAll = 1;
  showGalleryTitle = true;
};
```
and it didn't work. It shows up in the Nix store, and the systemd service has the environment variable set to the correct path, but the proxy itself doesn't seem to respect the config (potentially because it's not able to "see" it). See [this discussion upstream](https://github.com/alangrainger/immich-public-proxy/discussions/31#discussioncomment-13881434) for more details.

I see a bunch of "Invalid route" logs that don't seem super relevant per se, but potentially related.

### Steps to reproduce

As above^

### Expected behaviour

The config to actually configure the thing

### Screenshots

_No response_

### Relevant log output

```console
Jul 27 02:55:08 fledgeling ipp[22664]: 2025-07-27T02:55:08+02:00 Invalid route /.env
Jul 27 02:55:10 fledgeling ipp[22664]: 2025-07-27T02:55:10+02:00 Invalid route /vendor/phpunit/phpunit/src/Util/PHP/eval-stdin.php
Jul 27 06:39:33 fledgeling ipp[22664]: 2025-07-27T06:39:33+02:00 Invalid route /.env
Jul 27 06:39:33 fledgeling ipp[22664]: 2025-07-27T06:39:33+02:00 Invalid route /.env.save
Jul 27 06:39:34 fledgeling ipp[22664]: 2025-07-27T06:39:34+02:00 Invalid route /.env.prod
Jul 27 06:39:34 fledgeling ipp[22664]: 2025-07-27T06:39:34+02:00 Invalid route /api/.env
Jul 27 06:39:34 fledgeling ipp[22664]: 2025-07-27T06:39:34+02:00 Invalid route /dev/.env
Jul 27 06:39:35 fledgeling ipp[22664]: 2025-07-27T06:39:35+02:00 Invalid route /application/.env
Jul 27 06:39:35 fledgeling ipp[22664]: 2025-07-27T06:39:35+02:00 Invalid route /phpinfo.php
Jul 27 06:39:35 fledgeling ipp[22664]: 2025-07-27T06:39:35+02:00 Invalid route /phpinfo
--- snip ---
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

### Notify maintainers

@Jaculabilis 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429654
