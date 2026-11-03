From: "eelcovv" <eelcovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geogebra: set _JAVA_AWT_WM_NONREPARENTING for startup on non-reparenting window managers
Date: Tue, 03 Nov 2026 13:41:59 +0000
Message-ID: <582688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582688
X-GitHub-Login: eelcovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

GeoGebra does not start correctly from the Nixpkgs package in my Linux desktop
environment. Setting `_JAVA_AWT_WM_NONREPARENTING=1` when launching GeoGebra
fixes the problem.

### Possible fix

Set `_JAVA_AWT_WM_NONREPARENTING=1` in the `makeWrapper` invocation for the
Linux GeoGebra package.

### Steps to reproduce

1. Install the `geogebra` package from Nixpkgs.
2. Launch GeoGebra from the desktop entry or by running `geogebra`.
3. Observe that it does not start correctly: de canvas remains totally blank
4. Launch it with the environment variable set:
   `env _JAVA_AWT_WM_NONREPARENTING=1 geogebra`
5. GeoGebra starts correctly.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3";

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    packages.${system}.default = pkgs.geogebra;
  };
}

```
### Expected behaviour

GeoGebra should start correctly from the package's normal launcher.

### Screenshots

In de first I start the application directly, and then the canvas remains blank
https://github.com/user-attachments/assets/7959dac1-2d5d-477f-84f2-1e6a13f88315

In the second I use the option _JAVA_AWT_WM_NONREPARENTING=1 and this fixes the problem

https://github.com/user-attachments/assets/e02b55dd-f588-4ae8-b2fe-24dfabeca6b2

### Relevant log output
```console

```
### Additional context

AI assistance disclosure: I used an AI assistant to help research and draft this issue report. I reviewed the report and verified the reproduction steps and details.

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582688
