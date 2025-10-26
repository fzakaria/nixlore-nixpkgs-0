From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak6-client: Failed to open VDPAU backend
Date: Sun, 26 Oct 2025 02:02:25 +0000
Message-ID: <455691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455691
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

TeamSpeak6 fails to load VDPAU backend for hardware acceleration.

### Steps to reproduce

- Start teamspeak in terminal

### Expected behaviour

TS6 can find VDPAU backend

### Screenshots

https://github.com/user-attachments/assets/fa8cacb0-61a0-4a0d-b123-aee604e3b71f

### Relevant log output
```console
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory

(process:73515): GLib-GIO-CRITICAL **: 02:39:59.870: g_settings_schema_source_lookup: assertion 'source != NULL' failed
[73515:73533:1026/024003.034242:ERROR:../source/chromium/src/google_apis/gcm/engine/registration_request.cc:291] Registration response error message: DEPRECATED_ENDPOINT
[73515:73533:1026/024032.556259:ERROR:../source/chromium/src/google_apis/gcm/engine/registration_request.cc:291] Registration response error message: DEPRECATED_ENDPOINT
pool dtor
```
### Additional context

The error can be temporarily fixed with following overlay.
```SH
(final: prev: {
  teamspeak6-client = prev.teamspeak6-client.overrideAttrs (oldAttrs: rec {
    propagatedBuildInputs =
      (oldAttrs.propagatedBuildInputs or [ ])
      ++ (with prev.pkgs; [
        libvdpau
      ]);

    postInstall = (prev.postInstall or "") + ''
      wrapProgram $out/bin/TeamSpeak \
        --prefix LD_LIBRARY_PATH : "${
          prev.lib.makeLibraryPath (
            with prev.pkgs;
            [
              libvdpau
            ]
          )
        }"
    '';
  });
})
```
I've attached a Screenshot of the `Video` settings. Unfortunately, the options after the first two checkboxes are grayed out and cannot be changed. I suspect this depends on the availability of the screen sharing function. However, the error message in the terminal disappears.

In the future, it might also be useful to offer users the option to add further package dependencies to avoid cascading calls to `makeLibraryPath`.

### System metadata
```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`
```
### Notify maintainers

@drafolin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455691
