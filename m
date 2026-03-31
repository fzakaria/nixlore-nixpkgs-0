From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keycloak-config-cli: 6.4.0 -> 6.5.0
Date: Tue, 31 Mar 2026 09:25:44 +0000
Message-ID: <505242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505242
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Closes / supersedes #505158.

The bot PR (#505158) built successfully in nixpkgs-update's environment but failed on all platforms in the independent `nixpkgs-review` run by @ap-1:

- **`JavaScriptEvaluatorTest`** — 6.5.0 introduced JavaScript variable substitution via GraalVM Polyglot/Truffle. `org.graalvm.polyglot.Engine$ImplHolder` fails to initialize on plain OpenJDK because the Truffle runtime needs its native engine components, which aren't present in the Nix sandbox.
- **Integration tests (`*IT`)** — require a live Keycloak instance via Docker/Testcontainers, unavailable in the sandbox.

`doCheck = false` is the correct fix (with `mvnHash` updated accordingly since fewer test artifacts are fetched). Built and verified locally on x86_64-linux:

```
/nix/store/cy4s4ns15vryg2vs35kg12ks78bvfd2b-keycloak-config-cli-6.5.0
```

## Changes

- `version`: `6.4.0` → `6.5.0`
- `hash` + `mvnHash`: updated
- `doCheck = false`: added with explanatory comment

## Tested

- [x] Built on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505242
base-commit: 2e7de62d52fdd3b5cef02bcd06159660892fb05d
