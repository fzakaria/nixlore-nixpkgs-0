From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locate: services.locate.output not working
Date: Tue, 28 Jul 2026 14:11:22 +0000
Message-ID: <546702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546702
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I use an ephemeral setup with zfs and preservation. Because of that by default `/var/cache` resided in ram and that is the default location for the `locatedb`. I first tried in preservation to make it permanent but that did not work. `updatedb` kept complaining.

I then tried to adjust the db location diretly using this config:

```
  services.locate = {
    enable = true;
    package = pkgs.plocate; 
    interval = "02:15"; 
    output = "/state/locatedb";
  };
```

I rebuild the system, rebooted and manually run `updatedb`. I did create the `updatedb` file still in `/var/cache`. I assume because it tries to put the file there, that the `updatedb` complained with the presservation approach.

### Steps to reproduce

1. Set output path to somewhere else.
2. Rebuild the system
3. Run `updatedb`

### Expected behaviour

I expect the `locatedb` to be created where `services.locate.output` says it will be.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.20260726.8623c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/l2gisvk6pd5i2zn3a5cmdh8dmaghxf4s-source`

### Notify maintainers

@SuperSandro2000 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546702
