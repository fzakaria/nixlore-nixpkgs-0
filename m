From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd-dispatcher: should enable `useNetworkd` or emit warning
Date: Sat, 04 Jul 2026 22:44:44 +0000
Message-ID: <538523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538523
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

If you enable this module -- `services.networkd-dispatcher`, the underlying application will not run your scripts if `networking.useNetworkd` is not set to `true`.

### Steps to reproduce

```
{ 
  ... 
}:
{
  services = {
    networkd-dispatcher = {
      enable = true;
      rules = {
        "50-is-routable" = {
          onState = [ "routable" ];
          script = ''
            #!${pkgs.runtimeShell}
            ${lib.getExe' pkgs.busybox "echo"} "$IFACE is routable"
          '';
        };
      };
    };
  };
}
```

### Expected behaviour

In `journalctl -u networkd-dispatcher`, should observe the following message in logs:

```
...
Jul 04 17:22:56 ... networkd-dispatcher[966]: {interface_name} is routable
...
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Given `networkd` is not enabled by default yet, it can lead to unnecessary confusion/wasted time. I understand networkd is vastly different than existing networking configuration, so if auto enabling `networking.useNetworkd` is not feasible. Then at the very least, a warning or evaluation error should be emitted if `networking.useNetworkd` is not enabled.

(If maintainers do not have time to pick this up, I don't mind adding the necessary code. But please let me know how you want to proceed)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260630.e52c192`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/azw28p83b4vpz0r19sisv7baywjawsr1-source`

### Notify maintainers

@onny @res0Nanz @Majiir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538523
