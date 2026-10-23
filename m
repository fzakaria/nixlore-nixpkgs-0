From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentelemetry-cpp: fix cross compilation
Date: Fri, 23 Oct 2026 16:03:28 +0000
Message-ID: <577928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577928
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing state of the world was that this package hard coded broken to true if cross compiling, referencing a protobuf issue around it being difficult to specify the build protoc in cross compilation contexts.

When we remove that broken check and try to run `nix build .#pkgsCross.aarch64-multiplatform.opentelemetry-cpp.passthru.tests.full` we get:
```
> make[2]: *** No rule to make target 'gRPC_CPP_PLUGIN_EXECUTABLE-NOTFOUND', needed by 'generated/third_party/opentelemetry-proto/opentelemetry/proto/common/v1/common.pb.h'.  Stop.
> make[1]: *** [CMakeFiles/Makefile2:677: CMakeFiles/opentelemetry_proto.dir/all] Error 2
> make[1]: *** Waiting for unfinished jobs....
```
The solution is to add the buildPackages.grpc into the nativeBuildInputs when cross compiling so that the build is able to find the buildPlatform grpc_cpp_plugin. This gets us farther, but then we still have.
```
> -- PATH:/build/source/examples/grpc/protos:/build/source/examples/grpc/protos/messages.proto
> CMake Error at examples/grpc/CMakeLists.txt:16 (message):
>   gRPC::grpc_cpp_plugin target not found.  Please ensure that gRPC is
>   installed and found with find_package.
```
Which is the same failure in the examples. However, examples are not super useful in a programmatic sense, most consumers will want just the library to link against. As a result, we conditionally turn off the `WITH_EXAMPLES` when cross compiling and grpc is enabled.

Also, this PR augments the passthru test suites to not only provide the full feature set but also to toggle each one independently to validate that they are in fact independently toggleable and we have not missed a hidden dependency.

For my testing, I ran the power set of building on aarch64 and x86 natively and cross to the opposite platform for the base derivation and all the passthru tests in that same matrix, all of which passed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577928
base-commit: 901c54c08bdc20e00c2b3c73716b97497b1b3c74
