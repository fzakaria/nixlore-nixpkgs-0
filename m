From: "m-spitfire" <m-spitfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: caddy
Date: Sun, 27 Jul 2025 14:57:48 +0000
Message-ID: <428860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428860
X-GitHub-Login: m-spitfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Can't build caddy with cgi plugin on x86-64-linux:
```nix
    services.caddy = {
      enable = true;
      package = pkgs.caddy.withPlugins {
        plugins = [ "github.com/aksdb/caddy-cgi@v2.2.6" ];
        hash = "sha256-pkq0PIdd4+uSyjXf24rDR6hfVVEg4YMBF6cS38W1vsA=";
      };
    }
```
Results in 
```
Plugin "github.com/aksdb/caddy-cgi" not found in build:
  specified: "github.com/aksdb/caddy-cgi@v2.2.6"
  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/72zf0lqagxmr83qhdg3n1jph3fpfnjzv-caddy-src-with-plugins-926fdfffd4ca2904e454160df43754d6-2.10.0
source root is caddy-src-with-plugins-926fdfffd4ca2904e454160df43754d6-2.10.0
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
buildPhase completed in 1 minutes 33 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
?   	caddy	[no test files]
checkPhase completed in 1 minutes 30 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0
shrinking /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0/bin/caddy
checking for references to /build/ in /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0...
gzipping man pages under /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0/share/man/
patching script interpreter paths in /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0
stripping (with command strip and flags -S -p) in  /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0/lib /nix/store/4p2i0dxwnp861d3wg87i9kkkq1k1wriv-caddy-2.10.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Plugin "github.com/aksdb/caddy-cgi" not found in build:
  specified: "github.com/aksdb/caddy-cgi@v2.2.6"
  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream
```

### Additional context

I can build the package fine on other machines with `xcaddy build --with github.com/aksdb/caddy-cgi@v2.2.6`. I am not sure how to get the exact log output of xcaddy from nix build

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428860
