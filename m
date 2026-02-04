From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.ollama: starts before gfx card is online
Date: Wed, 04 Feb 2026 22:00:53 +0000
Message-ID: <487054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487054
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Despite proper configuration

```nix
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  nixpkgs.config.allowUnfree = true;

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
  };

  services.ollama = {
    enable = true;
    acceleration = "cuda";
    package = pkgs.ollama-cuda.override {
      # nvidia-smi --query-gpu=compute_cap --format=csv
      cudaArches = [ "89" ];
    };
  };
```

and `nvidia-smi` recognizing everything, Ollama runs my models almost always on the CPU.

Except, when I restart ollama.service once after the boot. It simply must be delayed until the gfx card is online:

```
  systemd.services.gfxrace = {
    before = [ "ollama.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.coreutils}/bin/sleep 60";
    };
    wantedBy = [ "multi-user.target" ];
    restartIfChanged = false;
  };
```

### Steps to reproduce

Idk, this seems a race condition.

### Expected behaviour

ollama.service shall specify gfx card devices via After= to delay itself, I guess.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.5198.e576e3c9cf9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/w5j7dql1w9jwylkvl5fji8pphc0rgidl-nixos-25.11/nixos`

### Notify maintainers

@abysssol @onny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/487054
