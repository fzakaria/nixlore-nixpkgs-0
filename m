From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs/firejail.nix: Cannot confine the application using AppArmor
Date: Fri, 02 Jan 2026 05:06:34 +0000
Message-ID: <476123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476123
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

when using firejail with 
```

  programs.firejail.enable = true;
  security.apparmor.enable = true;
```

I always see this warning
```
Warning: Cannot confine the application using AppArmor.
Maybe firejail-default AppArmor profile is not loaded into the kernel.
As root, run "aa-enforce firejail-default" to load it.

```

### Steps to reproduce

```

  programs.firejail.enable = true;
  security.apparmor.enable = true;
```

and configure an application with firejail with wrappedbinary like
```

    bitwarden-desktop = {
      executable = "${pkgs.bitwarden-desktop}/bin/bitwarden";
      profile = "${pkgs.firejail}/etc/firejail/bitwarden.profile";
    };
``` 

### Expected behaviour

no such warning

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tried this to link firejail's apparmour config to etc
```

  security.apparmor.includes =
    let
      src = "${pkgs.firejail}/etc/apparmor.d";

      # Recursively collect all regular files under `dir`, returning relative paths.
      collectFiles =
        dir: rel:
        let
          contents = builtins.readDir dir;
          names = builtins.attrNames contents;
        in
        lib.concatMap (
          name:
          let
            t = contents.${name};
            path = "${dir}/${name}";
            relPath = if rel == "" then name else "${rel}/${name}";
          in
          if t == "directory" then
            collectFiles path relPath
          else if t == "regular" || t == "symlink" then
            [ relPath ]
          else
            [ ]
        ) names;

      relFiles = collectFiles src "";

      firejailIncludes = lib.listToAttrs (
        map (rel: {
          # IMPORTANT: key becomes the filename under /etc/apparmor.d/
          name = rel;
          # value is a STORE PATH to the file
          value = "${src}/${rel}";
        }) relFiles
      );
    in
    firejailIncludes;
```

still

```

❯ sudo aa-enforce firejail-default                            
Can't find firejail-default in the system path list. If the name of the application
is correct, please run 'which firejail-default' as a user with correct PATH
environment set up in order to find the fully-qualified path and
use the full path as parameter.

❯ which firejail-default
firejail-default not found

❯ ls /etc/apparmor.d
abstractions  bin.lxc-start  firejail-default  local  lxc-containers  nixos
❯ 


```

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`



### Notify maintainers

@7c6f434c @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476123
