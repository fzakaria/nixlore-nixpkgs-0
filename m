From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb
Date: Mon, 22 Dec 2025 19:19:59 +0000
Message-ID: <473392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473392
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

i just made a devshell with mongodb on buildInputs, it does not compile

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/30rzajpmzwi2g94g9smlc85swmd6lim3-mongodb-7.0.26.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/nqx711jbg1xzxlr3bz5lbhc0zam9s9mn-mongodb-7.0.26
       Last 25 log lines:
       >       |                                   ~~~~~~~~~~~ ^
       > /nix/store/dydsbwzad8m1x7rzq1m9679dn0gnx1ax-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:78: note: in instantiation of member function 'std::vector<mongo::ChildWriteOp>::capacity' requested here
       >   532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
       >       |                                                                              ^
       > /nix/store/dydsbwzad8m1x7rzq1m9679dn0gnx1ax-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::ChildWriteOp>::__destroy_vector::operator()' requested here
       >   541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
       >       |                                                                   ^
       > src/mongo/s/write_ops/write_op.h:92:5: note: in instantiation of member function 'std::vector<mongo::ChildWriteOp>::~vector' requested here
       >    92 |     WriteOp(BatchItemRef itemRef, bool inTxn) : _itemRef(std::move(itemRef)), _inTxn(inTxn) {}
       >       |     ^
       > src/mongo/s/write_ops/write_op.h:41:8: note: forward declaration of 'mongo::ChildWriteOp'
       >    41 | struct ChildWriteOp;
       >       |        ^
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/s/mongos_main.o] Error 1
       > 7 errors generated.
       > scons: *** [build/nixos/mongo/s/catalog/sharding_catalog_client_impl.o] Error 1
       > scons: building terminated because of errors.
       > build/nixos/mongo/db/query/datetime/date_time_support.o failed: Error 1
       > build/nixos/mongo/db/commands/shutdown.o failed: Error 1
       > build/nixos/mongo/db/query/cursor_idl_validator.o failed: Error 1
       > build/nixos/mongo/db/keys_collection_manager_gen.o failed: Error 1
       > build/nixos/mongo/db/log_process_details.o failed: Error 1
       > build/nixos/mongo/s/mongos_main.o failed: Error 1
       > build/nixos/mongo/s/catalog/sharding_catalog_client_impl.o failed: Error 1
       For full logs, run:
         nix log /nix/store/30rzajpmzwi2g94g9smlc85swmd6lim3-mongodb-7.0.26.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`

### Notify maintainers

@offlinehacker

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473392
