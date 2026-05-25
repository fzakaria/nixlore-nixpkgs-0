From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Mon, 25 May 2026 18:33:12 +0000
Message-ID: <524127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Summary
this adds support to CUPS classes in a style similar to the `hardware.printers.ensurePrinters` option.

Classes in CUPS are groups of printers made by the user, usually in order to group similar printers. When a job is sent to a class, the job is attempted at each member printer until it succeeds. Classes can be thought of as 'logical printers', in that they can behave like printers, despite being an abstraction solely created by the print server.

### API Example
```nix
# some module.nix
{ ... }:
{
  hardware.printers.ensureClasses = {
    # combined categories
    "bw-laser" = {
      description = "Black and white laser printer";
    };
    "bw-inkjet" = {
      description = "Black and white inkjet printer";
    };
    "color-laser" = {
      description = "Color laser printer";
    };
    "color-inkjet" = {
      description = "Color inkjet printer";
    };

    # singular categories
    "bw" = {
      description = "Black and white printer";
      classes = [
        "bw-laser"
        "bw-inkjet"
      ];
    };
    "color" = {
      description = "Color printer";
      classes = [
        "color-laser"
        "color-inkjet"
      ];
    };
    "laser" = {
      description = "Laser printer";
      classes = [
        "bw-laser"
        "color-laser"
      ];
    };
    "inkjet" = {
      description = "Inkjet printer";
      classes = [
        "bw-inkjet"
        "color-inkjet"
      ];
    };
  };
}
```
```nix
# some other file.nix

...
hardware.printers.ensurePrinters = [{
  name = "brother-1";
  model = ...,
  deviceUri = "dnssd://somedevice?uuid=some uuid";
}];

hardware.printers.ensureClasses.bw-laser.printers = ["brother-1"]; # now, bw and laser, as well as bw-laser, will all include this printer.
...
```
## Potential Rough Edges

- Naming: Even though CUPS classes are a software abstraction, I chose to add this option to `hardware.printers` because classes are just a thin grouping over printers (they must only contain physical printers) and because CUPS treats classes like printers. Iwoud
- Type Signature: this module uses the type signature of `{string: {description?: string, printers?: [string], classes?: [string], location?: string}}` instead of something like `[{name: string, description?: string, location?: string, classes?: [string], printers?: [string]}]` because the former seems more idiomatic to me. If there are issues(eg validating the class name), I would have no problem at all switching over to the latter style.
- Classes are added in a hackish way: In order to fulfill the "promise" of this option, namely, that if a class is declared, it should exist (even if empty), I had to use a hack in order to get CUPS to create the empty classes. It looks something like this:
    ```bash
    $ lpadmin -p _tmp -v file:/dev/null  # creating a dummy printer we will delete later
    $ lpadmin -p _tmp -c className # adding dummy printer to the class, thereby creating the class. This is the only way of adding classes in CUPS.
    $ lpadmin -x _tmp # we remove the sole printer in the class, but not the class itself.
    ```
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Requested Reviewers

- @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524127
base-commit: 64b7af55c5adecff92379d9f7d4b36d36848181d
