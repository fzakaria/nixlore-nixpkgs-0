From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot/plymouth: logo example url is not valid
Date: Fri, 28 Nov 2025 11:12:53 +0000
Message-ID: <465914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465914
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

the example url is no longer a valid reference
```
      logo = mkOption {
        type = types.path;
        # Dimensions are 48x48 to match GDM logo
        default = "${pkgs.nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png";
        defaultText = literalExpression ''"''${pkgs.nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png"'';
        example = literalExpression ''
          pkgs.fetchurl {
            url = "https://nixos.org/logo/nixos-hires.png";
            sha256 = "1ivzgd7iz0i06y36p8m5w48fd8pjqwxhdaavc0pxs7w1g7mcy5si";
          }
        '';
        description = ''
          Logo which is displayed on the splash screen.
          Currently supports PNG file format only.
        '';
      };
```
`https://nixos.org/logo/nixos-hires.png` is not found.
The nearest equivalents I can see are `https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg` or `https://brand.nixos.org/logos/nixos-logo-default-gradient-black-regular-horizontal-recommended.svg` but the comments say 'Currently supports PNG file format only' and both of these suggestions are `.svg` so would need to be put through converter first (reference https://github.com/NixOS/nixpkgs/issues/198368 for `.png` only issue)

### Steps to reproduce

Using the current example url results in errors when attempting to switch

### Expected behaviour

gfx url is found and switch/build completes without error

### Screenshots

going to the example url in a browser confirms its no longer valid

https://github.com/user-attachments/assets/5af085dc-d9dc-449a-a743-f18588a60cbf

### Relevant log output
```console
error: Cannot build '/nix/store/3mj8jx9b7c3ba11k17wxfma4yr9j3hwc-nixos-hires.png.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ppr9cz6472yhi4d3p3miq86hi08sdyri-nixos-hires.png
       Last 17 log lines:
       >
       > trying https://nixos.org/logo/nixos-hires.png
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download nixos-hires.png from any mirror
       For full logs, run:
         nix log /nix/store/3mj8jx9b7c3ba11k17wxfma4yr9j3hwc-nixos-hires.png.drv
error: Cannot build '/nix/store/2yllfl58nz0v93n527b6wvvykbfnqich-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x9jfg8yj1cd2yg9233k6chm7c3sdfr9w-etc
error: Cannot build '/nix/store/dc66x1kr739i944h3lxm5nk2lsbp59pc-plymouth-logos.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cfcd6405wsiav0rb86mbbdvwmp7ixww8-plymouth-logos
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

### Notify maintainers

teams.gnome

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465914
