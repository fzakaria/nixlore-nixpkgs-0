From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: caddy.withPlugins
Date: Sun, 22 Mar 2026 08:24:00 +0000
Message-ID: <502141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502141
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build caddy.withPlugins
```
        package = pkgs.caddy.withPlugins {
          plugins = [ "github.com/caddy-dns/porkbun@v0.3.1" ];
          hash = "sha256-Pb27UcjTRfGCmcCAvSZtaXNPANyeH46MeCw3APPv9uI=";
        };

```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 12 derivations will be built:
  /nix/store/w9c86gk21l7m5m6cm5g72jx1qdc88sm0-caddy-2.11.2.drv
  /nix/store/jyg03mnq4fbqd3j18fsqp98ivq2i7va6-Caddyfile-formatted.drv
  /nix/store/511a4wqiffp07ph2jjgs0vplnyyfa72a-X-Reload-Triggers-caddy.drv
  /nix/store/a3x6x2i97y3k9ggg9rmn8329d4km4vk8-user-units.drv
  /nix/store/xmc2abpy77fna8qcc3fy6bhxj210i4mr-unit-caddy.service.drv
  /nix/store/dm69n7i2vb3qf0rd0j8vrzngsn1sy42i-system-units.drv
  /nix/store/sqkypy0k9zp6v91rqnz6zckl67ky28mg-system-shutdown.drv
  /nix/store/vq2r374yvlrh5rpgfglqw5psvdzvxafp-user-generators.drv
  /nix/store/wnbcy5mlkvhm061s56m87y30s4a50bsc-system-generators.drv
  /nix/store/qiw6dv2fkf2f0ckqdis1y164sayg097x-etc.drv
  /nix/store/i95zrg5hgq1ns4f6cakwxc63jv5fj9nh-activate.drv
  /nix/store/yhzb8mq5vq36c1n5a2hpd1fyangziwpf-nixos-system-niflheim-26.05.20260321.6c9a78c.drv
building '/nix/store/w9c86gk21l7m5m6cm5g72jx1qdc88sm0-caddy-2.11.2.drv'...
error: Cannot build '/nix/store/w9c86gk21l7m5m6cm5g72jx1qdc88sm0-caddy-2.11.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xl9sj4574jbixxp21yscmjnv9lbpjvvi-caddy-2.11.2
       Last 10 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1z6bh3i7dh0slywq9biigs2bmzggm3ln-caddy-src-with-plugins-522d33ce40d6842a5704a3a4d13c4a1d-2.11.2
       > source root is caddy-src-with-plugins-522d33ce40d6842a5704a3a4d13c4a1d-2.11.2
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > go: go.mod requires go >= 1.26.1 (running go 1.25.8; GOTOOLCHAIN=local)
       For full logs, run:
         nix log /nix/store/w9c86gk21l7m5m6cm5g72jx1qdc88sm0-caddy-2.11.2.drv
error: Cannot build '/nix/store/jyg03mnq4fbqd3j18fsqp98ivq2i7va6-Caddyfile-formatted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/swpc6qwypi93z70wwvpma2pgl4fg99jw-Caddyfile-formatted
error: Cannot build '/nix/store/qiw6dv2fkf2f0ckqdis1y164sayg097x-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/350skw1nj1frg5s2qx37dfyrr424zyfs-etc
error: Cannot build '/nix/store/yhzb8mq5vq36c1n5a2hpd1fyangziwpf-nixos-system-niflheim-26.05.20260321.6c9a78c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rldcwxbybd3qfm50l3yvl03r6pv3w4qx-nixos-system-niflheim-26.05.20260321.6c9a78c
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source`

### Notify maintainers

@stepbrobd @techknowlogick @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502141
