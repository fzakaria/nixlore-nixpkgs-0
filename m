From: "eduardolat" <eduardolat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/olivetin: fix option casing (ListenAddressSingleHTTPFrontend -> listenAddressSingleHTTPFrontend)
Date: Mon, 17 Aug 2026 23:09:22 +0000
Message-ID: <553745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553745
X-GitHub-Login: eduardolat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `services.olivetin` module defines `ListenAddressSingleHTTPFrontend` using PascalCase. However, OliveTin's YAML parser expects `camelCase` (`listenAddressSingleHTTPFrontend`).

Because of this casing mismatch, OliveTin completely ignores the setting. If a user manually defines `services.olivetin.settings.listenAddressSingleHTTPFrontend`, it passes through via `freeformType` and works, but leaves a dead `ListenAddressSingleHTTPFrontend` key in the generated YAML file.

See:

- Upstream reference: https://github.com/OliveTin/OliveTin/blob/main/config.yaml#L7 uses `listenAddressSingleHTTPFrontend`.
- Implementation: https://github.com/OliveTin/OliveTin/blob/main/service/internal/config/config.go#L182 see the struct tag that defines it camel cased
- Config lib used by OliveTin is case sensitive: https://github.com/knadh/koanf#order-of-merge-and-key-case-sensitivity

### Steps to reproduce

1. Enable `services.olivetin.enable = true;` in your NixOS configuration.
2. Run `nixos-rebuild test`.
3. Inspect the generated configuration with `cat /run/olivetin/config/config.yaml`.
4. Observe that `ListenAddressSingleHTTPFrontend` is generated in PascalCase and ignored by the OliveTin binary.
5. Observe that if you instead use `services.olivetin.settings.listenAddressSingleHTTPFrontend` then OliveTin reacts to it (but the default PascalCased `ListenAddressSingleHTTPFrontend` remains in the generated config)

### Expected behaviour

The module should generate `listenAddressSingleHTTPFrontend` in camelCase so OliveTin picks up the frontend listen address.

### Screenshots

_No response_

### Relevant log output

```console
ListenAddressSingleHTTPFrontend: 127.0.0.1:8000  # Incorrect
listenAddressSingleHTTPFrontend: 127.0.0.1:49302 # Correct
```

### Additional context

Fixing this involves changing `ListenAddressSingleHTTPFrontend` to `listenAddressSingleHTTPFrontend` in `nixos/modules/services/misc/olivetin.nix`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.20260623.667d5cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/7isc1kmi35qlsqxb201hagr4zy9mkifw-source`

### Notify maintainers

@Defelo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553745
