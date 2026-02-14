From: "matdegg" <matdegg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Sat, 14 Feb 2026 19:48:14 +0000
Message-ID: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489
X-GitHub-Login: matdegg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The nix config for homepage-dashboard usually removes quotes around values when writing the .yaml configuration. But it is not the case for environment variables, which prevents the environment variables to be replaced.

### Steps to reproduce

For instance, with the following snippet of nix configuration : 

```
widget = {
      type = "qbittorrent";
      url = "https://qbit.zoltraak.eu";
      enableLeechProgress = "true";
      username = "{{HOMEPAGE_VAR_USERNAME}}";
      password = "{{HOMEPAGE_VAR_PASS}}";
};
```

We obtain in ```services.yaml```

```
widget:
      enableLeechProgress: 'true'
      password: '{{HOMEPAGE_VAR_PASS}}'
      type: qbittorrent
      url: https://qbit.zoltraak.eu
      username: '{{HOMEPAGE_VAR_USERNAME}}'
```

### Expected behaviour

Environment variables are copied without quotes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g02rq8ap30x3fp8zrz07ip5v1s0pzidn-source`

### Notify maintainers

@parthiv-krishna 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490489
