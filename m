From: "james7132" <james7132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libretranslate: Perpetual memory leak, not set up for production use.
Date: Tue, 10 Mar 2026 10:08:31 +0000
Message-ID: <498500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498500
X-GitHub-Login: james7132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

LibreTranslate, as set up by default, does not use gunicorn [which is recommended for production deployments](https://community.libretranslate.com/t/libretranslate-under-load/482) due to a memory leak bug that has not been solved since 2024.🙃

### Steps to reproduce

Config used:
```nix
  services.libretranslate = {
    enable = true;
    configureNginx = true;
    domain = "<PRIVATE SUBDOMAIN HERE>";
  };
```
Query the server several times through nginx, and the allocated memory is never freed. Eventually, the OOM killer starts to kill processes.

### Expected behaviour

The memory is freed after each request.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

Maintainer: @misuzu

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498500
