From: "Lixilia" <Lixilia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-webui
Date: Tue, 20 Oct 2026 17:20:42 +0000
Message-ID: <576478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576478
X-GitHub-Login: Lixilia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Use nixpkgs nixos-unstable at revision 09063bd1f2b36fd9fd793c36dfade7bd40a93dfc (flake input `nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"`)
2. Enable the service: `services.open-webui.enable = true;` with `nixpkgs.config.allowUnfree = true;`
3. Run `sudo nixos-rebuild switch --flake .#nixos`
4. The build of `open-webui-0.12.3` fails in the fixup phase

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Builder called die: makeWrapper doesn't understand the arg --set FRONTEND_BUILD_DIR /nix/store/...-open-webui-frontend-0.12.3/share/open-webui
```

### Additional context

* The failure comes from this line in `pkgs/by-name/op/open-webui/package.nix 

makeWrapperArgs = [ "--set FRONTEND_BUILD_DIR ${frontend}/share/open-webui" ];


* It is one list element containing spaces resulting in makeWrapper to treat it as a single unknown argument.
* I managed to get a workaround working by using:
services.open-webui = {
  enable = true;
  package = pkgs.open-webui.overrideAttrs (_: {
    makeWrapperArgs = [
      "--set"
      "FRONTEND_BUILD_DIR"
      "${pkgs.open-webui.frontend}/share/open-webui"
    ];
  });
};

* I searched for open PRs and issues for open-webui + makeWrapper and found nothing that covers this issue. #575605 (PYTHONPATH) is open but unrelated, and it would likely need the same separate-element form for its new flag.
* This system is built from a flake tracking nixos-unstable at revision 09063bd1f2b36fd9fd793c36dfade7bd40a93dfc
* Not on Hydra: open-webui is unfree.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261017.09063bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`

### Notify maintainers

@shivaraj-bh 
@codgician 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc


Disclosure: this report was drafted with the help of an AI assistant (Claude Sonnet 5.5, by Anthropic). I reproduced the build failure on my own system, tested the workaround, and reviewed the text before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576478
