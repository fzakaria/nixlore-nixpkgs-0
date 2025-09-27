From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-matter-server: Dashboard not working
Date: Sat, 27 Sep 2025 16:28:23 +0000
Message-ID: <446702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446702
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to access `http://localhost:5580/` results in `404: Not Found`.

### Steps to reproduce

1. Enable with `services.matter-server.enable = true;`
2. Go to `http://localhost:5580/`

### Expected behaviour

The dashboard should be shown (just like when using Docker)

### Additional context

When downloading the equivalent docker image, the dashboard can be accessed without any additional steps:

```yaml
services:
  matter:
    image: ghcr.io/matter-js/python-matter-server:8.1.1
    container_name: matter
    ports:
      - "5580:5580"
```

However, this does not seem to happen when using nixpkgs. Additionally, within `/nix/store/[HASH]-python3.13-python-matter-server-8.1.0/lib/python3.13/site-packages` I can only find the directory `matter_server` and not `dashboard` -- the project structure from [python-matter-server](https://github.com/matter-js/python-matter-server) does not seem to be copied entirely.

I am not sure how the python packager works, but adding the following snippet did help fetching the `dashboard` to `site-packages`:
```nix
{
  services.matter-server.package =
    with pkgs;
    python-matter-server.overrideAttrs (oldAttrs: {
      postPatch = oldAttrs.postPatch or "" + ''
        substituteInPlace pyproject.toml --replace-quiet \
          'matter_server = ["py.typed", "dashboard/**"]' \
          '
            matter_server = ["py.typed"]
            dashboard = ["**"]
          '

        substituteInPlace pyproject.toml --replace-quiet \
          'include = ["matter_server*"]' \
          'include = ["matter_server*", "dashboard*"]'
      '';
    });
}
```
This did not help with the initial issue, but seems to be relevant as the `dashboard` directory was missing entirely before.

### System metadata

```bash
~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.810175.b2a3852bd078`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable, sops-nix"`
 - nixpkgs: `/nix/store/kjbbdixgr8m5jqbw4b01h7ky3s18pyqm-nixos-25.05/nixos`
```

### Notify maintainers

@dotlambda @fabaff @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446702
