From: "ErikBPF" <ErikBPF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: passthru.jsonschema paths use placeholder "out" and are unusable outside the derivation
Date: Thu, 02 Jul 2026 19:26:02 +0000
Message-ID: <537917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537917
X-GitHub-Login: ErikBPF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`opencode.passthru.jsonschema` is meant to expose the config/tui JSON schemas the package installs, but it is defined with `placeholder "out"`:

```nix
passthru = {
  jsonschema = {
    config = "${placeholder "out"}/share/opencode/config.json";
    tui = "${placeholder "out"}/share/opencode/tui.json";
  };
  ...
};
```

(`pkgs/by-name/op/opencode/package.nix`, observed at b5aa0fbd538984f6e3d201be0005b4463d8b09f8, lines ~167-170)

`placeholder "out"` only resolves inside the derivation whose output it names. In `passthru` — which is evaluated by *consumers*, outside any builder — it renders as the raw placeholder hash path and never points at anything:

### Steps to reproduce

```console
$ nix eval --raw nixpkgs#opencode.passthru.jsonschema.config
/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/opencode/config.json
```

Interpolating it into another derivation (e.g. a flake check that validates a generated `opencode.json` against the schema) makes that path land inside the *consuming* derivation's `$out`, where the file does not exist:

```
FileNotFoundError: [Errno 2] No such file or directory:
  '/nix/store/...-my-check/share/opencode/config.json'
```

### Expected behavior

The passthru should reference the opencode output itself:

```nix
passthru.jsonschema = {
  config = "${finalAttrs.finalPackage}/share/opencode/config.json";
  tui = "${finalAttrs.finalPackage}/share/opencode/tui.json";
};
```

Verified working: with this change `nix eval` yields a real store path and downstream derivations can `check-jsonschema --schemafile ${opencode.passthru.jsonschema.config} ...` against it.

Happy to open a PR if the `finalPackage` form is acceptable.

### Metadata

- package: `opencode` 1.17.9 (also present on master)
- maintainers: @delafthi @DuskyElf @graham33

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537917
