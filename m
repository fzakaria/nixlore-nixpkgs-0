From: "GEMISIS" <GEMISIS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb: Build Failures
Date: Sat, 15 Nov 2025 15:39:02 +0000
Message-ID: <461961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461961
X-GitHub-Login: GEMISIS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempting to build mongodb as a dependency of Unifi, it's just failing completely

### Steps to reproduce

# Steps to Reproduce MongoDB Build Failure (`mongodb-7.0.25`)

These steps reproduce the MongoDB build failure currently occurring on
NixOS when MongoDB 7.0.25 is built from source. The error originates from
MongoDB’s SCons build system (`Internal Error: no cycle found for node`)
and consistently fails regardless of system configuration.

This repro intentionally uses the **default MongoDB package** pulled via
a common module (`services.unifi`) but the failure also occurs when
building `mongodb-7_0` directly.

---

## 1. Create a minimal NixOS flake enabling Unifi (which pulls in MongoDB)

**flake.nix**
```nix
{
  description = "Minimal MongoDB 7.0.25 build failure reproduction";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.repro-host = nixpkgs.lib.nixosSystem {
        inherit system;

        modules = [
          {
            networking.hostName = "repro-host";
            system.stateVersion = "24.11";

            # Unifi service (requires MongoDB)
            services.unifi.enable = true;

            # Allow unfree because MongoDB is unfree
            nixpkgs.config.allowUnfree = true;
          }
        ];
      };
    };
}
````

---

## 2. Attempt to build the system
```
sudo nixos-rebuild switch --flake .#repro-host
```
or more conservatively:
```
sudo nixos-rebuild build --flake .#repro-host
```
---

## 3. Observe MongoDB failing during build

The build attempts to compile:
```
/nix/store/...-mongodb-7.0.25.drv
```
Since MongoDB is unfree, no binary substitutes exist, so the package
builds locally.

During compilation, the SCons build system eventually fails with
multiple internal dependency resolution errors:
```
Internal Error: no cycle found for node build/nixos/mongo/client/libread_preference.a (...)
Internal Error: no cycle found for node build/nixos/mongo/db/storage/deferred_drop_record_store.o (...)
Internal Error: no cycle found for node build/nixos/mongo/db/s/type_shard_collection.o (...)
Internal Error: no cycle found for node build/nixos/mongo/util/net/http_client_curl.o (...)
...
```
Followed by:
```
builder for '...-mongodb-7.0.25.drv' failed with exit code 2
```
---

## 4. This failure blocks any dependent service or system rebuild

Any service that depends on MongoDB (e.g., Unifi) fails to build:
```
error: 1 dependencies of derivation '...-unit-unifi.service.drv' failed to build
error: 1 dependencies of derivation '...-system-units.drv' failed to build
error: 1 dependencies of derivation '...-nixos-system-repro-host.drv' failed to build
```
---

# Summary

Rebuilding MongoDB 7.0.25 (`mongodb-7_0`) from source currently fails on
NixOS due to SCons internal errors (`no cycle found for node`). The
failure is deterministic and occurs during standard package evaluation
with no overrides. Because MongoDB is unfree, Hydra does not provide
substitutes, making this a blocking issue for all services that depend on
MongoDB.

### Expected behaviour

Should just build with no issues.

### Screenshots

_No response_

### Relevant log output
```console
# Relevant Log Output

Below is the relevant portion of the MongoDB 7.0.25 build failure when
attempting to build `mongodb-7_0` from source on NixOS. All host-specific
details have been removed.

---

## MongoDB build failure (`mongodb-7.0.25.drv`)



error: builder for '/nix/store/sxp0d3vjb3rs5q6v56ymlri0bfffnypx-mongodb-7.0.25.drv'
failed with exit code 2



### Last 25 log lines:



Internal Error: no cycle found for node build/nixos/mongo/client/libread_preference.a
Internal Error: no cycle found for node build/nixos/mongo/db/storage/deferred_drop_record_store.o
Internal Error: no cycle found for node build/nixos/mongo/db/pipeline/libgranularity_rounder.a
Internal Error: no cycle found for node build/nixos/mongo/s/libcommon_s.a
Internal Error: no cycle found for node build/nixos/mongo/db/s/set_allow_migrations_coordinator.o
Internal Error: no cycle found for node build/nixos/mongo/db/libgeneric_cursor.a
Internal Error: no cycle found for node build/nixos/mongo/db/storage/librecord_store_base.a
Internal Error: no cycle found for node build/nixos/mongo/util/net/http_client_curl.o
Internal Error: no cycle found for node build/nixos/mongo/db/allocate_cursor_id.o
Internal Error: no cycle found for node build/nixos/mongo/util/net/libhttp_client_impl.a
Internal Error: no cycle found for node build/nixos/mongo/scripting/libscripting.a
Internal Error: no cycle found for node build/nixos/mongo/db/query/query_stats/libquery_stats.a
Internal Error: no cycle found for node build/nixos/mongo/client/libclientdriver_network.a
Internal Error: no cycle found for node build/nixos/mongo/db/s/drop_collection_coordinator.o
Internal Error: no cycle found for node build/nixos/mongo/db/transaction/transaction_operations.o

File "SCons/Taskmaster/**init**.py", line 1128, in cleanup
build/nixos/mongo/db/repl/tenant_migration_recipient_service.o failed: Error 1
build/nixos/mongo/db/s/type_shard_collection.o failed: Error 1
build/nixos/mongo/db/api_parameters_gen.o failed: Error 1
build/nixos/mongo/db/repl/check_quorum_for_config_change.o failed: Error 1
build/nixos/mongo/db/rs_local_client.o failed: Error 1
build/nixos/mongo/db/repl/shard_merge_recipient_op_observer.o failed: Error 1
build/nixos/mongo/db/exec/batched_delete_stage.o failed: Error 1
build/nixos/mongo/db/commands/create_indexes_cmd.o failed: Error 1



---

## Downstream failures

Because MongoDB fails, any dependent services or units fail as well:



error: 1 dependencies of derivation '...-unit-<service>.drv' failed to build
error: 1 dependencies of derivation '...-system-units.drv' failed to build
error: 1 dependencies of derivation '...-nixos-system-<host>.drv' failed to build



---

# Summary

The `mongodb-7.0.25` SCons build fails with multiple internal
dependency-graph resolution errors such as:



Internal Error: no cycle found for node ...



This is a deterministic failure and blocks any NixOS system or service
that depends on the default `mongodb-7_0` package.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@offlinehacker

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461961
