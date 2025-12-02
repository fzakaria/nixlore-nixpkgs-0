From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pipewire: pulseaudio socket owned by wrong group when systemWide = true
Date: Tue, 02 Dec 2025 00:32:49 +0000
Message-ID: <466987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466987
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`/run/pulse/native` is owned by the `pipewire` group instead of the `audio` group, meaning that I have to add myself to the `pipewire` group in order to get pulseaudio to work. This should instead just be owned by the `audio` group.

### Steps to reproduce

```nix
services.pipewire.enable = true;
services.pipewire.pulse.enable = true;
services.pipewire.systemWide = true;
```

### Expected behaviour

`/run/pulse/native` should be owned by the audio group

### Screenshots

_No response_

### Relevant log output

```console
❯ ls -la /run/pulse/
total 0
drwxr-xr-x  2 root     root      60 Dec  2 00:18 .
drwxr-xr-x 29 root     root     720 Dec  2 00:19 ..
srw-rw----  1 pipewire pipewire   0 Dec  2 00:18 native
```

### Additional context

I need to have two users sharing access to a single audio device, and would like to use pipewire. Therefore pipewire has to be run system-wide in this instance.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOwOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/3w2nr2aq2gp76nb6lh1alx6h10mwvp5d-source`

### Notify maintainers

@Kranzes @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466987
