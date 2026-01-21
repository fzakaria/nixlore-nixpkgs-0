From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: customLovelaceModules always get in the `configuration.yaml`, even if the lovelace mode is storage
Date: Wed, 21 Jan 2026 09:03:46 +0000
Message-ID: <482219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482219
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I use at least one `services.home-assistant.customLovelaceModules`, the _lovelace mode_ is not respected.
As an example, I have this modul:
```nix
customLovelaceModules = [
    (pkgs.stdenv.mkDerivation (let
      rev = "2.2.1";
      repo = "better-thermostat-ui-card";
    in {
      pname = repo;
      version = rev;
      src = pkgs.fetchFromGitHub {
        owner = "KartoffelToby";
        inherit repo rev;
        hash = "sha256-YUvfkkMkcCtotvUOf8UL7AscPncfNYFApe4WiUDzmqw=";
      };

      dontBuild = true;

      installPhase = ''
        mkdir -p $out
        cp dist/${repo}.js $out/
      '';

      passthru = {
        entrypoint = "${repo}.js";
        inherit repo rev;
      };
    }))
  ];
```
The resource will get always into the _configuration.yaml_, even if I use the lovelace mode storage (default).
I now have a script to change the file under _.storage_:
```nix
patchLovelaceResources = pkgs.writeShellScriptBin "exec-start" ''
    FILE="${config.services.home-assistant.configDir}/.storage/lovelace_resources"
    if grep -q "${card.passthru.repo}.js?${card.passthru.rev}" "$FILE"; then
      exit 0
    fi

    sed -i -E "s#(/local/nixos-lovelace-modules/${card.passthru.repo}\.js)\?[^\"']*#\1?${card.passthru.rev}#g" "$FILE"
  '';
```
and the config `services.home-assistant.lovelace.resources = lib.mkForce null;`.
this works at least for my usecase.

### Steps to reproduce

Add a `services.home-assistant.customLovelaceModules` and leave the _lovelace mode_ on _storage_.

### Expected behaviour

When I use the storage mode, no resource should added to the configuration.yaml.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Maybe don't only fix this bug, also add replace from the version in the _.storage_ dir, but that is maybe not wanted.
Thanks for your time to maintain this!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-2-pve, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@dotlambda @fabaff @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482219
