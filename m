From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glycin in flatpak apps fails to launch, all SVG rendering broken, "Loader process exited early with status '1'Command"
Date: Fri, 26 Jun 2026 19:49:35 +0000
Message-ID: <535787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535787
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

when running glycin inside a flatpak app, the rendering does not work.

This happened since todays update on NixOS-unstable, before it did not occur (though I did not test Loupe)

### Steps to reproduce

- install Loupe or Inkscape as flatpak
- open an SVG file


### Expected behaviour

it should work

### Screenshots

_No response_

### Relevant log output

```console
Loader process exited early with status '1'Command:
 env -i XDG_RUNTIME_DIR="/run/user/1002" "flatpak-spawn" "--sandbox" "--watch-bus" "--directory=/" "--forward-fd=37" "prlimit" "--as=6529780940" "/usr/libexec/glycin-loaders/2+/glycin-svg" "--dbus-fd" "37"
```

### Additional context

this happens inside of other applications that use glycin for SVG rendering too, like apps that reach out to external SVG icons.

It is likely caused by some change in the seccomp / bubblewrap / usernamespaces / landlock / flatpak bundle, but I dont know where a recent change occurred yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`


### Notify maintainers

Linux: @thoughtpolice @alyssais @K900 @Ma27 @zowoq @balsoft @infinisil @andir @leona-ya @pyrox0 
Flatpak: @getchoo 
Bubblewrap: @dotlambda 
Libglycin (nixpkgs): @jtojnar @bobby285271 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535787
