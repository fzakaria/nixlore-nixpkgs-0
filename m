From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tandoor-recipes: Images don't seem to work by default.
Date: Sun, 22 Feb 2026 22:00:13 +0000
Message-ID: <493144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493144
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It seems like images don't work by default. I can upload the image, I see it on the file system, but when I load the page, there is no image. I think the reason is that we need the server (like nginx) to serve the images for us.

### Steps to reproduce

Basic setup. I think this can be done with just enabling the service, but my setup is as bellow
```
  services.tandoor-recipes = {
    enable = true;
    address = "localhost";
    port = 8080;
    extraConfig = {
      DB_ENGINE = "django.db.backends.postgresql";
      POSTGRES_HOST = "/run/postgresql";
      POSTGRES_USER = dbUser;
      POSTGRES_DB = dbName;

      # Needed to fix issues in (system.stateVersion < 26.05). We had to manually move these directories.
      MEDIA_ROOT = "/var/lib/tandoor-recipes/media";

      # Enable the FDC api.
      FDC_API_KEY = "*********";
    };
  };
```
### Expected behaviour

This should allow me to updload images for a recipe and see them on load.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Is there any other setup that we are expecting to get images to work?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@jvanbruegge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493144
