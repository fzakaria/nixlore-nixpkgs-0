From: "NigelRook" <NigelRook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/samba: Fails to build when used with `package = pkgs.samba4Full`
Date: Mon, 09 Mar 2026 18:29:10 +0000
Message-ID: <498305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498305
X-GitHub-Login: NigelRook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

nixpkgs sha: aca4d95fce4914b3892661bcb80b8087293536c6

I get an error evaluating the samba module when using `package = pkgs.samba4Full`. Initially encountered using deploy-rs, but verified using nixos-rebuild and a more minimal setup.


### Steps to reproduce

```
  services.samba = {
    enable = true;
    package = pkgs.samba4Full;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = config.networking.hostName;
        "netbios name" = config.networking.hostName;
        "security" = "user";
        # note: localhost is the ipv6 localhost ::1
        "hosts allow" = "192.168.2. 127.0.0.1 localhost";
        "hosts deny" = "0.0.0.0/0";
        "guest account" = "nobody";
        "map to guest" = "bad user";
      };
    };
  };
```

### Expected behaviour

System builds

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while checking flake output 'nixosConfigurations'
         at /nix/store/gqrcw91sa5613xalwgas4934xa7jd89a-source/flake.nix:36:5:
           35|     # Please replace my-nixos with your hostname
           36|     nixosConfigurations = let
             |     ^
           37|       systemDef = hostName: hostModules: nixpkgs.lib.nixosSystem {

       … while checking the NixOS configuration 'nixosConfigurations.elka'

       … while calling the 'head' builtin
         at /nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.samba-nmbd.serviceConfig':

       … while evaluating definitions from `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source/nixos/modules/services/network-filesystems/samba.nix':

       … while calculating requiredPythonModules for python3.11-cherrypy-18.10.0:

       … while calculating requiredPythonModules for python3.11-jaraco-collections-5.2.1:

       … while calculating requiredPythonModules for python3.11-jaraco-text-4.0.0:

       … while calculating requiredPythonModules for python3.11-inflect-7.5.0:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-9.1.0 not supported for interpreter python3.11
🚀 ❌ [deploy] [ERROR] Failed to check deployment: Nix checking command resulted in a bad exit code: Some(1)
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260227.dd9b079`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kzqqrhnhh9q3dnrj3x10cdihmj09yc8p-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/498305
