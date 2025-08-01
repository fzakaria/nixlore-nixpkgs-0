From: "JaimeValdemoros" <JaimeValdemoros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: caddy.withPlugins + protomaps/go-pmtiles/caddy
Date: Fri, 01 Aug 2025 11:24:04 +0000
Message-ID: <430090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430090
X-GitHub-Login: JaimeValdemoros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

The following example fails to build:
```
# caddy/default.nix
{ caddy }: caddy.withPlugins {
    plugins = ["github.com/protomaps/go-pmtiles/caddy@v1.28.0"];
    hash = "sha256-QVyV1PPYqQQnS531BDzp8Equ0le1AzyOHbsCjeOVlew=";
}
```
```
# flake.nix
{
  inputs = {
    systems.url = "github:nix-systems/default-linux";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };
  outputs = inputs @ { self, systems, nixpkgs, ...}: {
    packages = nixpkgs.lib.genAttrs (import systems) (system: {
      caddy = nixpkgs.legacyPackages.${system}.callPackage ./caddy {};
    });
  };
}
````
```
$ nix build .#caddy
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/v9xanmcv0h4ccg9p7kz8ipc10sl9m245-caddy-2.10.0.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/18v0gna43agjc2s0rk34r68bn2zag7lq-caddy-src-with-plugins-0a0f58ec48a1a65770c392901b1b19fe-2.10.0
       > source root is caddy-src-with-plugins-0a0f58ec48a1a65770c392901b1b19fe-2.10.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > Running phase: checkPhase
       > ?           caddy   [no test files]
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0
       > shrinking /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0/bin/caddy
       > checking for references to /build/ in /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0...
       > gzipping man pages under /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0/share/man/
       > patching script interpreter paths in /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0
       > stripping (with command strip and flags -S -p) in  /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0/lib /nix/store/1pvr962xi2fq9x9rdq0bbfvxcwq1lm9i-caddy-2.10.0/bin
       > Running phase: installCheckPhase
       > Plugin "github.com/protomaps/go-pmtiles/caddy" not found in build:
       >   specified: "github.com/protomaps/go-pmtiles/caddy@v1.28.0"
       >   plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream
       For full logs, run 'nix log /nix/store/v9xanmcv0h4ccg9p7kz8ipc10sl9m245-caddy-2.10.0.drv'.
```

### Additional context

I'm trying to use the `pkgs.caddy.withPlugins` feature to build Caddy with https://pkg.go.dev/github.com/protomaps/go-pmtiles/caddy.

I can build successfully with `xcaddy`:
```
$ xcaddy build --with github.com/protomaps/go-pmtiles/caddy@v1.28.0
$ ./caddy/caddy build-info | grep pmtiles
dep     github.com/protomaps/go-pmtiles v1.28.0 h1:Q23U0DqfVE0PM2ZVcehgZ4yIjd73jcK5UMKcX6K5R3c=
```

However the repro steps I've created fail with the log output provided.

Relevant code seems to be at https://github.com/NixOS/nixpkgs/blob/02cba078ce3c0f317bd016acf5f72053cddb6766/pkgs/by-name/ca/caddy/plugins.nix#L119

I'm guessing this is a mismatch between `github.com/protomaps/go-pmtiles/caddy` in the input and `github.com/protomaps/go-pmtiles` in the `xcaddy` output? I'd be happy to raise a PR to make the code grab the first 3 segments of the path if that's the right solution.

Note I can work around it by disabling the install check:
```
{ caddy }: (caddy.withPlugins {
    plugins = ["github.com/protomaps/go-pmtiles/caddy@v1.28.0"];
    hash = "sha256-QVyV1PPYqQQnS531BDzp8Equ0le1AzyOHbsCjeOVlew=";
}).overrideAttrs (finalAttr: prevAttrs: {
    doInstallCheck = false;
})
```
```
$ ./result/bin/caddy build-info | grep pmtiles
dep     github.com/protomaps/go-pmtiles v1.28.0
```

I spotted https://github.com/NixOS/nixpkgs/issues/428860, but this seems to be a separate issue. Interestingly the example from that issue that has a similar structure but doesn't suffer the same problem with the `build-info` output:
```
$ ./result/bin/caddy build-info | grep cgi
dep     github.com/aksdb/caddy-cgi/v2   v2.2.6
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.718610.8eb3b6a2366a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Br1ght0ne @stepbrobd @techknowlogick @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430090
