From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rdkafka: no longer supports SASL/SCRAM authentication
Date: Tue, 15 Jul 2025 06:55:02 +0000
Message-ID: <425304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425304
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`librdkafka` used to be able to authenticate against Kafka clusters using SASL/SCRAM, but the build provided by Nixpkgs 25.05 no longer supports this.

### Steps to reproduce

1. Create a kafka cluster (perhaps using a public docker container, or AWS MSK). Ensure that cluster requires SASL/SCRAM authentication.
2. Attempt to authenticate against this cluster with a tool built against `librdkafka`.
3. Observe authentication failure that `rdkafka` from `nixpkgs` only supports `PLAIN` build option.

### Expected behaviour

Packages that use `rdkafka` (e.g., `kcat`) should be able to successfully authenticate against clusters using SASL/SCRAM authentication

### Relevant log output

```
% Fatal error at consumer_run:960:
% ERROR: Failed to create consumer: No provider for SASL mechanism SCRAM-SHA-512: recompile librdkafka with libsasl2 or openssl support. Current build options: PLAIN
```

### Additional context

The build system switch from `mklove` to `cmake` seems to have caused this, as CMake fails to detect a SASL library and silently disables SASL/SCRAM support.

Adding `pkg-config` to `nativeBuildInputs` and `cyrus_sasl` to `buildInputs` seems to resolve this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250622.c7ab752`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(endgame): `""`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/m9ixqfn070r888862v5q94fhjrqppxrf-source`

### Notify maintainers

@commandodev

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425304
