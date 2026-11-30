From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brscan4: does not provide passthru.saneBackendNames
Date: Mon, 30 Nov 2026 08:37:30 +0000
Message-ID: <595460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595460
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Update fails 

### Steps to reproduce

```
hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.brscan4 ];
    # ...
};
```

### Minimal reproducer

```nix

```

### Expected behaviour

It builds

### Screenshots

_No response_

### Relevant log output

```console
━ 1 Errors: 
┃ error:
┃        … while evaluating a branch condition
┃          at «github:nixos/nixpkgs/d9479961b0aad699cf4ab2f6b5b4d8751dabeaea?narHash=sha256-HunDlGCH5bjca3BHwRWYAEysLtHazGhqteeKXWH04Pk%3D»/lib/asserts.nix:200:5:
┃           199|     in
┃           200|     if failedAssertions != [ ] then
┃              |     ^
┃           201|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
┃ 
┃        … while calling the 'catAttrs' builtin
┃          at «github:nixos/nixpkgs/d9479961b0aad699cf4ab2f6b5b4d8751dabeaea?narHash=sha256-HunDlGCH5bjca3BHwRWYAEysLtHazGhqteeKXWH04Pk%3D»/lib/asserts.nix:198:26:
┃           197|     let
┃           198|       failedAssertions = catAttrs "message" (filter (x: !x.assertion) assertions);
┃              |                          ^
┃           199|     in
┃ 
┃        … while evaluating the option `environment.etc':
┃ 
┃        … while evaluating definitions from `/nix/store/lxmk2rpj9x14xxf2l9w3jyr1zsql0x4j-source/nixos/modules/services/hardware/sane.nix':
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: /nix/store/cg8z7h87aa6pq4c1ccsnzn6lqhl9vl6h-brscan4-0.4.10-1 is configured as a SANE backend, but does not set `passthru.saneBackendNames`.
┃ 
┃        If this package comes from nixpkgs, please report an issue; otherwise set `passthru.saneBackendNames`
┃        to a list of SANE backend names it provides.
┣━━━ Downloads       │ Host                                                       
┃        │     │     │       localhost                                            
┃        │ ↓ 1 │     │ cache.nixos.org (https)                                    
┗━ ∑ ↓ 0 │ ↓ 1 │ ⏸ 0 │ ⚠ Exited with 1 errors reported by nix at 09:31:03 after 8s
Error: 
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:1044
```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261122.619c39f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/store/xs6i9a5w079gvi789hnx9zy2w9rkrw1n-source`


### Notify maintainers

@jraygauthier 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595460
