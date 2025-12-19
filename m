From: "PSanetra" <PSanetra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: bwrap error on ubuntu with home-manager
Date: Fri, 19 Dec 2025 09:45:06 +0000
Message-ID: <472331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472331
X-GitHub-Login: PSanetra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am trying to install zoom-us using home-manager on ubuntu, but after installation zoom can not be started and simply prints the follwing error:

```
bwrap: setting up uid map: Permission denied
```

I guess it has something to do with the apparmor configuration on ubuntu. See also this blog post: https://funos.org/solve-bwrap-permission-denied/

I am not sure how to configure the apparmor profile as the path to the bwrap binary in the nix store would always change, right? Would it be possible instead to remove bwrap from the zoom package? I am not sure why bwrap is needed for zoom to run.

### Steps to reproduce

Install zoom using home-manager on ubuntu 24.04 and try to run it.

### Expected behaviour

Zoom should start without the observed bwrap error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-90-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/psanetra/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@philiptaron @ryan4yin @Yarny0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472331
