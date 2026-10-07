From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/cloudflared: add ingressList option
Date: Wed, 07 Oct 2026 21:50:52 +0000
Message-ID: <571515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571515
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflared matches ingress rules top to bottom and uses the first one that matches. `services.cloudflared.tunnels.<name>.ingress` is an attribute set keyed by hostname, so the order of the rules can't be controlled and there can only be one rule per hostname. In practice this means:

- `app.example.com` and `*.example.com` can't be combined, as `*` sorts before letters and the wildcard always wins.
- Rules for the same hostname with different `path`s can't be expressed at all.

This adds `services.cloudflared.tunnels.<name>.ingressList`, which takes the rules as a list:
```nix
services.cloudflared.tunnels.<name>.ingressList = [
  { hostname = "app.example.com"; path = "/api/.*"; service = "http://localhost:8080"; }
  { hostname = "app.example.com"; service = "http://localhost:3000"; }
  { hostname = "*.example.com"; service = "http://localhost:80"; }
];
```
`ingress` is left as is and both can be used together; rules from `ingressList` are matched first, then those from `ingress`, then `default`.

The first commit adds a NixOS test that only checks the generated configuration, using cloudflared's offline `ingress validate` and `ingress rule <url>` subcommands. It was run against the unmodified module first, so the order `ingress` produces today is pinned and stays the same with this change.

Fixes #417377

## Alternative: one `ingress` option taking both forms

I also tried making `ingress` itself accept either a list or te list as the canonical form. `types.either` doesn't work forthat, since it fails as soon as the two forms are mixed across modules, and `types.coercedTo` converts each definition separately, so two modules setting
different attributes of the same hostname would end up as two m type:
```nix
  # also accepts the attribute set form used before 26.11; not `either`,
  # as that fails when both forms are used in different module
  ingressType =
    let
      list = lib.types.listOf ingressRule;
      attrs = lib.types.attrsOf (lib.types.either lib.types.st
      toRule =
        hostname: rule:
        if builtins.isString rule then
          {
            inherit hostname;
            service = rule;
          }
        else
          rule // { inherit hostname; };
    in
    lib.mkOptionType {
      name = "ingress";
      description = "${list.description} or ${attrs.description}";
      descriptionClass = "conjunction";
      check = x: builtins.isList x || builtins.isAttrs x;
      merge =
        loc: defs:
        let
          split = lib.partition (def: builtins.isAttrs def.value) defs;
          legacy = attrs.merge loc split.right;
        in
        # attribute set rules in the same order as before: set
        list.merge loc split.wrong
        ++ lib.mapAttrsToList toRule (lib.filterAttrs (_: buil
        ++ lib.mapAttrsToList toRule (lib.filterAttrs (_: builtins.isString) legacy);
      getSubOptions = list.getSubOptions;
      emptyValue.value = [ ];
    };
```
with `ingress` becoming
```nix
              ingress = lib.mkOption {
                type = ingressType;
                default = [ ];
                ...
```
and the config generation collapsing to
```nix
          ingress = map (rule: filterConfig (filterConfig rule)) tunnel.ingress ++ [
            { service = tunnel.default; }
          ];
```
This passes the same tests and produces byte-identical configu set definitions. The upside is a single option whose shapematches cloudflared's own `ingress` key. The downsides are that the attribute set compatibility has to live inside the type for as long as it is
supported, and that `config.services.cloudflared.tunnels.<nameo a list afterwards, which would break anything reading it asan attribute set. A separate option seemed easier to review and to deprecate cleanly, so I went with that, but I'm happy to switch the PR over if you'd
rather have the single option.

---

Either way, I think a list is the better fit for this option ired's configuration is, it's the only form that can expressordering and multiple rules per hostname, and the attribute set has the wildcard sorting problem above. A possible path would be: `ingressList` now, a deprecation warning on `ingress` after it has been in a releasecoming the list (or being removed in favour of `ingressList`). I'd like to hear what the module maintainers think about that before proposing anything breaking.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571515
base-commit: 9349a2df05aeae3106f34bc62a932a8f5a1d6f52
