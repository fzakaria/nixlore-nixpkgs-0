From: "nanokoala" <nanokoala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpufetch: fails to detect NVIDIA GPU (CUDA backend disabled on NixOS)
Date: Mon, 04 May 2026 13:00:10 +0000
Message-ID: <516500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516500
X-GitHub-Login: nanokoala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Running `gpufetch` fails to detect an available NVIDIA GPU even though the system clearly has one present and recognized at the PCI level.

The tool outputs:
[ERROR]: No GPU was detected! Available GPUs are:
- GPU 0:
  * Vendor: NVIDIA
  * PCI id: 10de:21c4

It then reports:
- CUDA backend: OFF
- Intel backend: ON

This suggests that the NVIDIA GPU is visible but unusable due to the CUDA backend not being enabled or not being properly linked in the Nixpkgs build of `gpufetch`.

### Steps to reproduce

1. Install gpufetch from Nixpkgs:
   nix-shell -p gpufetch
   (or via system configuration)

2. Ensure system has an NVIDIA GPU (confirmed via lspci):
   lspci | grep -i nvidia

3. Run:
   gpufetch

4. Observe failure:
   - GPU detected at PCI level
   - CUDA backend reported as OFF
   - No usable GPU detected

### Expected behaviour

`gpufetch` should correctly detect and display information about the NVIDIA GPU when it is present and functional on the system, assuming appropriate drivers are installed.

At minimum:
- CUDA backend should be enabled if supported
- NVIDIA GPU should be selected and displayed instead of reporting failure

### Screenshots

_No response_

### Relevant log output

```console
~ gpufetch
[ERROR]: No GPU was detected! Available GPUs are:
- GPU 0:
  * Vendor: NVIDIA
  * PCI id: 10de:21c4
Please, make sure that the appropiate backend is enabled:
- CUDA backend:  OFF
- Intel backend: ON
Visit https://github.com/Dr-Noob/gpufetch#2-backends for more information
```

### Additional context

- The issue appears to be related to how `gpufetch` is built in Nixpkgs, specifically that CUDA support is not enabled.
- This may require:
  - Enabling CUDA during build (if optional)
  - Adding proper dependencies (e.g., cudatoolkit)
  - Ensuring dynamic linking works under NixOS sandboxing

- The GPU is correctly detected by the system outside of gpufetch (e.g., via `lspci`), so this is not a hardware or driver detection issue at the OS level.

- Potential root cause:
  gpufetch in Nixpkgs is built without CUDA backend support.

### System metadata

```
~ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-zen1, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"home-manager, nix-snapd, nixos, nur"`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`
```

### Notify maintainers

@bot-wxt1221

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516500
