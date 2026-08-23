From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/misc/locate: Support running updatedb as user nobody
Date: Sun, 23 Aug 2026 13:49:20 +0000
Message-ID: <555749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555749
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

[Before NixOS 26.05 a `service.locate.localuser` option existed](https://nixos.org/manual/nixos/unstable/release-notes#sec-release-25.05-incompatibilities), with the intention to run `updatedb` as user `nobody` with restricted access, even though it was only applied when using findutils locate.  Now the option is gone entirely -- `updatedb` is always run as `root`.

### Steps to reproduce

Set `services.locate.enable = true` on NixOS 26.05.

### Expected behaviour

I would like to have more fine-grained control over which user can find which files, and thus the option to run `updatedb` as a non-root user with restricted access.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

In Home Manager, I have set:
```nix
{
  systemd.user = {
    services = {
      updatedb = {
        Unit = {
          Description = "Update the per-user locate database";
          ConditionACPower = true;
        };
        Service = {
          Type = "oneshot";
          ExecStart = "${lib.getExe' osConfig.services.locate.package "updatedb"} --require-visibility no --output %h/.cache/locatedb --database-root %h";
          LimitNOFILE = 131072;
          IOSchedulingClass = "idle";
          PrivateTmp = true;
          PrivateDevices = true;
          PrivateNetwork = true;
        };
      };
    };
  };
}
```

Then I set `LOCATE_PATH="${HOME}/.cache/locatedb"` to merge the per-user locate DB and the system locate DB in searches.  This way only my user can find their own files, but system files can be found by everyone.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.05 (Yarara), 26.05.20260819.b18a4b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9lplbspbhqv0lv5fzi7539kddrls0grp-source`

### Notify maintainers

@SuperSandro2000 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555749
