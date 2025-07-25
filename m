From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: infinite recursion when used in an overlay
Date: Fri, 25 Jul 2025 08:58:11 +0000
Message-ID: <428266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428266
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://discourse.nixos.org/t/overlay-with-overridden-fetchurl-to-access-resources/67131

I would like to override all instances of `fetchurl` to use a dynamically generated `netrc` file with the `netrcPhase` and associated options. This is incredibly important for enterprise adoption of Nix as it enables short lived tokens to be used as credentials in fetchers. However, this is not currently practical as the following results in an infrec error:
```nix
 final: prev: {
        foo = pkgs.hello;
        fetchurl =
          args:
          prev.fetchurl (
            args
            // {
              netrcPhase = ''
               BAR=''$(do-dynamic-stuff)
                cat > netrc <<EOF
                machine foobar
                        login FOO
                        password ''$BAR
                EOF
              '';
            }
          );
      };
```
This is because `fetchurl` depends on `cacert` which itself depends on `fetchurl`. The current workaround is to additionally override cacert as follows
```nix
(prev.fetchurl.override {
    inherit (pkgsOld) cacert;
})
```
but this is rather wasteful as we now have to deal with a second pristine instance of nixpkgs that must be used in `do-dynamic-stuff`. I am rather suprised at the infrec error as I though nix's lazy evaluation would allow it to work. I am raising this issue because I think overriding `fetchurl` in this manner, along with the nix config `extra-sandbox-paths` should be the default way to pass and use secrets in nix builds and it is important to make this ergonomic for enterprise use.

### Steps to reproduce

Run the following flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs =
    inputs:
    let
      system = "x86_64-linux";
      overlay = final: prev: {
        fetchurl =
          args:
          prev.fetchurl (
            args
            // {
              netrcPhase = ''
                cat > netrc <<EOF
                machine foobar
                        login FOO
                        password BAR
                EOF
              '';
            }
          );
      };
      pkgs = (inputs.nixpkgs.legacyPackages.${system}.extend overlay);
    in
    {
      packages.${system}.default = pkgs.fetchurl {
        url = "https://github.com/developit/unfetch/archive/refs/tags/isomorphic-4.0.2.tar.gz";
        hash = "sha256-Qwp5O4055CoHFx+ifJE0gcVlfeHyrg0H4Isp6XC0pkk=";
      };

    };
}
```
### Expected behaviour

This should work to make authenticated fetches with dynamically generated tokens due to nix's lazy evaluation, but instead I get an infrec error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250615.791f227`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428266
