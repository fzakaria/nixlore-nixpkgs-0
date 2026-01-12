From: "basbebe" <basbebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnuradio
Date: Mon, 12 Jan 2026 09:52:31 +0000
Message-ID: <479296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479296
X-GitHub-Login: basbebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Will fail (commit e9efeac16ca11eabff1f69eb196beff4f0d72dc4):
```bash
nix build "github:NixOS/nixpkgs/e9efeac16ca11eabff1f69eb196beff4f0d72dc4#legacyPackages.x86_64-linux.gnuradio"
```

error:

```
this derivation will be built:
  /nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv
building '/nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv'...
gnuradio-wrapped> substituteStream() in derivation gnuradio-wrapped-3.10.12.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/lvws8zr6lv8nsli7hpyzszqyq2gi5s9k-gnuradio-wrapped-3.10.12.0/bin/gnuradio-companion')
error: builder for '/nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv' failed to produce output path for output 'man' at '/nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv.chroot/root/nix/store/3g7qnm12kdnl3dwwmw2rz42r6fhvamhb-gnuradio-wrapped-3.10.12.0-man'
```

Will succeed (parent commit, c78768e154c880add599fe81fc71598b4a40f268):
```bash
nix build "github:NixOS/nixpkgs/c78768e154c880add599fe81fc71598b4a40f268#legacyPackages.x86_64-linux.gnuradio"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318959755

### Relevant log output

```console
this derivation will be built:
  /nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv
building '/nix/store/6ryjgwk2dzlpbmrp8vy2b9ydqkb5nrfg-gnuradio-wrapped-3.10.12.0.drv'...
gnuradio-wrapped> substituteStream() in derivation gnuradio-wrapped-3.10.12.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/lvws8zr6lv8nsli7hpyzszqyq2gi5s9k-gnuradio-wrapped-3.10.12.0/bin/gnuradio-companion')
```

### Additional context

It seems that since e9efeac16ca11eabff1f69eb196beff4f0d72dc4 (@SuperSandro2000 ) gnuradio doesn't build anymore with an error mentioning that the `man` output failed to produce an output path.

c78768e154c880add599fe81fc71598b4a40f268 (the parent commit) still builds.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@doronbehar @bjornfor @fpletz @jiegec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479296
