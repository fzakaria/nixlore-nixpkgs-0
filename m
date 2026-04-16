From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ENTE: Build fails
Date: Thu, 16 Apr 2026 00:35:25 +0000
Message-ID: <510450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510450
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I used to have a pinned Nixpkgs input, and just removed the pin to get the latest version  ( at the moment : 08dacfca559e1d7da38f3cf05f1f45ee9bfd213c).

When trying to update my NixOS server, the build failed and pointed at Ente, for which a patch failed





### Steps to reproduce

Have 
```nix
services.ente.web.enable = true'
```

Run `nix flake update` and `nixos-rebuild switch --flake .`

### Expected behaviour

Nixos system builds Without breaking and Ente works.

### Screenshots

_No response_

### Relevant log output

```console
Last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/y83i2zqsfkrw30l2j4v0syfmckyb882b-source
       > source root is source/web
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteStream() in derivation ente-web-cast-1.3.32: ERROR: pattern https://ente.io doesn't match anything in file 'apps/payments/src/services/billing.ts'
```

### Additional context

I suspect this line to be the culprit: https://github.com/NixOS/nixpkgs/blob/d63f32e4c10fa767dfd9bfb47ac2ea5d351a77ae/pkgs/by-name/en/ente-web/package.nix#L87

Edit: when removing this line, the next (`apps/photos/src/pages/shared-albums.tsx \`) also breaks stuff. 

The package definition tries to patch `apps/payments/src/services/billing.ts` replacing ente's URL into the config's given URL for the web app and it seems that the file does not exist anymore or does not have the ente URL in.

I am not confident enough that I can just remove the culprit line.

### System metadata

nix-shell -p nix-info --run "nix-info -m"                                                                                                                                            took 2m2s
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510450
