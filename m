From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wlx-overlay-s: openvr backend doesn't work
Date: Thu, 11 Sep 2025 01:40:24 +0000
Message-ID: <441936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441936
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The OpenVR backend does not work, probably because the vrclient.so from SteamVR is a dynamically linked library not built for NixOS. With wlx patched to print the error from VR_Init, we get `Will not use OpenVR: EVRInitError(102): VRInitError_Init_VRClientDLLNotFound`

### Steps to reproduce

Launch wlx-overlay-s with SteamVR open

### Expected behaviour

OpenVR backend initialises successfully

### Screenshots

_No response_

### Relevant log output

```console
sapphire in ~ λ wlx-overlay-s --openvr
Logging to /tmp/wlx.log
  2025-09-11T00:35:24.313936Z  INFO wlx_overlay_s: Welcome to wlx-overlay-s version 25.4.2-unknown!
    at src/main.rs:103

  2025-09-11T00:35:24.314866Z  INFO wlx_overlay_s: It is Wed Sep 10 19:35:24 2025.
    at src/main.rs:108

  2025-09-11T00:35:24.316134Z  WARN wlx_overlay_s::backend::openvr: Will not use OpenVR: Context init failed
    at src/backend/openvr/mod.rs:72

  2025-09-11T00:35:24.316158Z ERROR wlx_overlay_s: No more backends to try
    at src/main.rs:170
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers

@Scrumplex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441936
