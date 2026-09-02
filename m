From: "Shrucks-Dxz" <Shrucks-Dxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-vpn: Split tunneling backend missing from package.
Date: Wed, 02 Sep 2026 15:24:37 +0000
Message-ID: <559185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559185
X-GitHub-Login: Shrucks-Dxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version 

- Stable (26.05)

### Describe the bug

This issue is present in both stable and unstable.
When the app starts it logs this warning: 

`proton.vpn.split_tunneling.interface:52 | WARNING | Split tunneling backend not found`

And the split tunneling option is not visible in the app. 

According to this post about the issue (https://discourse.nixos.org/t/split-tunnelling-with-protonvpn/74540):

The problem lies in the fact the that the package closure includes proton-vpn-local-agent and proton-vpn-api-core, but not proton-vpn-daemon. And that the split tunneling entry point exists in python313Packages.proton-vpn-daemon:

`[proton_loader_split_tunneling]
split_tunneling_service = proton.vpn.daemon.split_tunneling:SplitTunnelingDbusClient`

That same thread also has a user who managed to find a flimsy workaround to the issue.


### Steps to reproduce

Launch proton-vpn from either stable or unstable from terminal and look at the Warning, then navigate to the settings and search for the non-existent split tunneling option. 

### Expected behaviour

The backend should be present, removing the warning and making the split tunneling option appear.  

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.05 (Yarara), 26.05.20260829.c5c4a43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/vin7xkmskj4k065z1w7bwwwwp4dbfv93-source`

### Notify maintainers

@anthonyroussel 
@delafthi 
@Steinhagen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559185
