From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.grpcio-tools: protoc and runtime version mismatch (5.29.0 vs 6.30.2) in nixos-25.05
Date: Fri, 29 Aug 2025 09:44:52 +0000
Message-ID: <438198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438198
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Right now gRPC Python services that generates `*_pb2.py` and `*_pb2_grpc.py` using `python3Packages.grpcio-tools` from nixos-25.05 and trying to run using `python3Packages.grpcio` packages from the same channel show this warning during service start:
```
/nix/store/7mzmg098g4aygps2vlw2p9d3lz368839-python3.12-protobuf-6.30.2/lib/python3.12/site-packages/google/protobuf/runtime_version.py:98: UserWarning: Protobuf gencode version 5.29.0 is exactly one major version older than the runtime version 6.30.2 at service.proto. Please update the gencode to avoid compatibility violations in the next runtime release.
  warnings.warn(
```
And indeed `grpcio-tools` do not use protoc from the derivation inputs but uses bundled version of protobuf repo which in turn uses protoc version 5.29.0: https://github.com/grpc/grpc/tree/v1.71.0/third_party (see protobuf submodule) -> https://github.com/protocolbuffers/protobuf/blob/v29.0/src/google/protobuf/compiler/versions.h#L58

At the same time `grpcio` uses `probobuf` version from the derivation input with runtime version 6.30.2: https://github.com/protocolbuffers/protobuf/blob/v30.2/python/google/protobuf/runtime_version.py#L30-L32.

One of the solution is to update `grpcio` and `grpcio-tools` to version 1.72 which updates embedded `protobuf` version to version 30.0 and uses protoc version 6.30.0: https://github.com/protocolbuffers/protobuf/blob/v30.0/src/google/protobuf/compiler/versions.h#L58

### Steps to reproduce

flake.nix:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem(system: let pkgs = nixpkgs.legacyPackages.${system}; in {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs.python3Packages; [ grpcio grpcio-tools ];
      };
    }
  );
}
```

service.proto:
```proto
syntax = "proto3";

package dummy;

service Dummy{ }
```

service.py:
```py
from concurrent import futures
import os
import grpc
import service_pb2, service_pb2_grpc

class Dummy(service_pb2_grpc.DummyServicer):
    pass

if __name__ == "__main__":
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    service_pb2_grpc.add_DummyServicer_to_server(Dummy(), server)
    port = os.environ.get("PORT", "50051")
    server.add_insecure_port(f"[::]:{port}")
    server.start()
    print(f"gRPC Python server listening on {port}")
    server.wait_for_termination()
```

```
$ python -m grpc_tools.protoc --proto_path=. --python_out=. --grpc_python_out=. service.proto
$ python service.py
/nix/store/7mzmg098g4aygps2vlw2p9d3lz368839-python3.12-protobuf-6.30.2/lib/python3.12/site-packages/google/protobuf/runtime_version.py:98: UserWarning: Protobuf gencode version 5.29.0 is exactly one major version older than the runtime version 6.30.2 at service.proto. Please update the gencode to avoid compatibility violations in the next runtime release.
  warnings.warn(
gRPC Python server listening on 50051
```

### Expected behaviour

There should not be any warnings when you generate gRPC stubs and then run them with default package versions in stable nixos release.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

This is completely irrelevant, but since this field is mandatary here is output for the machine I've used to debug issue:
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.0-122-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438198
