From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-sdk-for-cpp: use finalAttrs.src.name for sourceRoot
Date: Tue, 06 Jan 2026 16:31:57 +0000
Message-ID: <477487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477487
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `source` should be hard coded. This breaks when setting `config.fetchedSourceNameDefault = "full"`.

It's a similar situation to #468444

Here's how I'm testing:
```
  nix-build --expr '
      let
        pkgs = import /home/jrestivo/dev/nixpkgs {
          config = {
            fetchedSourceNameDefault = "full";
          };
        };
        azure = pkgs.azure-sdk-for-cpp;
      in
      [
        azure.core
        azure.core-amqp
        azure.core-tracing-opentelemetry
        azure.data-tables
        azure.identity
        azure.messaging-eventhubs
        azure.messaging-eventhubs-checkpointstore-blob
        azure.security-attestation
        azure.security-keyvault-administration
        azure.security-keyvault-certificates
        azure.security-keyvault-keys
        azure.security-keyvault-secrets
        azure.storage-blobs
        azure.storage-common
        azure.storage-files-datalake
        azure.storage-files-shares
        azure.storage-queues
      ]
    '
```
`azure.security-attestation` is broken for me with this change, but I don't think that's caused by the change. The rest build for me.

`azure.security-attestation`'s error:
```
error: Cannot build '/nix/store/gy90g8i5rmr7rgfbia4k9927wvc55j8n-azure-sdk-for-cpp-security-attestation-1.2.0-beta.1-unreleased-2025-03-12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/183mgb7g5hm2v5vjb2c1vg9pqj0wmw2z-azure-sdk-for-cpp-security-attestation-1.2.0-beta.1-unreleased-2025-03-12
         /nix/store/348k25kh91skx79gci848kwvmqfmg08i-azure-sdk-for-cpp-security-attestation-1.2.0-beta.1-unreleased-2025-03-12-dev
       Last 25 log lines:
       >       |                                                                               ^~~~~~~~~~~~~~~~~~
       > [9/11] Building CXX object CMakeFiles/azure-security-attestation.dir/src/private/attestation_deserializers_private.cpp.o
       > In file included from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/private/attestation_deserializers_private.hpp:17,
       >                  from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/private/attestation_deserializers_private.cpp:14:
       > /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/inc/azure/attestation/attestation_client.hpp:179:69: warning: 'Azure::Core::Context::ApplicationContext' is deprecated: ApplicationCont
ext is no longer supported. Instead customers should create their own root context objects. [-Wdeprecated-declarations]
       >   179 |         Azure::Core::Context const& context = Azure::Core::Context::ApplicationContext) const;
       >       |                                                                     ^~~~~~~~~~~~~~~~~~
       > In file included from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/inc/azure/attestation/attestation_client_models.hpp:13,
       >                  from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/private/attestation_client_models_private.hpp:13,
       >                  from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/private/attestation_deserializers_private.hpp:16:
       > /nix/store/ngr5iqnal61fxjlwiv6gbqdf3dpb0kin-azure-sdk-for-cpp-core-1.16.1-dev/include/azure/core/context.hpp:381:79: note: declared here
       >   381 |         "own root context objects.")]] static const AZ_CORE_DLLEXPORT Context ApplicationContext;
       >       |                                                                               ^~~~~~~~~~~~~~~~~~
       > [10/11] Building CXX object CMakeFiles/azure-security-attestation.dir/src/attestation_administration_client.cpp.o
       > In file included from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/attestation_administration_client.cpp:5:
       > /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/inc/azure/attestation/attestation_client.hpp:179:69: warning: 'Azure::Core::Context::ApplicationContext' is deprecated: ApplicationCont
ext is no longer supported. Instead customers should create their own root context objects. [-Wdeprecated-declarations]
       >   179 |         Azure::Core::Context const& context = Azure::Core::Context::ApplicationContext) const;
       >       |                                                                     ^~~~~~~~~~~~~~~~~~
       > In file included from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/inc/azure/attestation/attestation_client_models.hpp:13,
       >                  from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/inc/azure/attestation/attestation_administration_client.hpp:6,
       >                  from /build/azure-sdk-for-cpp-1.1.0-github-source/sdk/attestation/azure-security-attestation/src/attestation_administration_client.cpp:4:
       > /nix/store/ngr5iqnal61fxjlwiv6gbqdf3dpb0kin-azure-sdk-for-cpp-core-1.16.1-dev/include/azure/core/context.hpp:381:79: note: declared here
       >   381 |         "own root context objects.")]] static const AZ_CORE_DLLEXPORT Context ApplicationContext;
       >       |                                                                               ^~~~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/gy90g8i5rmr7rgfbia4k9927wvc55j8n-azure-sdk-for-cpp-security-attestation-1.2.0-beta.1-unreleased-2025-03-12.drv
error: build of '/nix/store/00q1m79i9xy1f4al25bbg5gixqclng7g-azure-sdk-for-cpp-security-keyvault-secrets-4.3.0-beta.4.drv', '/nix/store/0ld3sq2nyr8mh3k4vp13fpq0w05da6wg-azure-sdk-for-cpp-core-amqp-1.0.0-beta.11.drv', '/nix/store/6i5
8dlzwnvqxjg105f47a1f0q42kdp52-azure-sdk-for-cpp-core-tracing-opentelemetry-1.0.0-beta.4.drv', '/nix/store/6y0d67mcxs7lvsk0g9cs70mrfayxl6fy-azure-sdk-for-cpp-keyvault-keys-4.5.0-beta.3.drv', '/nix/store/8mxsacx0pj5ra4mcrx9d1hq1nfzwcx
ms-azure-sdk-for-cpp-messaging-eventhubs-checkpointstore-blob-1.0.0-beta.1.drv', '/nix/store/bvnwy59qvfns8a33pl4jnnz6kwsw00n8-azure-sdk-for-cpp-storage-blobs-12.15.0.drv', '/nix/store/cgc0jlwnzm89k6xksyd52z53jqmb9sn4-azure-sdk-for-c
pp-storage-queues-12.5.0.drv', '/nix/store/gy90g8i5rmr7rgfbia4k9927wvc55j8n-azure-sdk-for-cpp-security-attestation-1.2.0-beta.1-unreleased-2025-03-12.drv', '/nix/store/lsf5d1wkvqj3r93z6snjfl48w48n7rqy-azure-sdk-for-cpp-security-keyv
ault-certificates-4.3.0-beta.4.drv', '/nix/store/lvbcn9i9i3llc44vy36vlz5dgvw6lmk4-azure-sdk-for-cpp-messaging-eventhubs-1.0.0-beta.10.drv', '/nix/store/nxskmamypqncv92d4iaij94pa2hfq1q5-azure-sdk-for-cpp-keyvault-administration-4.0.0
-beta.5.drv', '/nix/store/sc2kd5bay6qz37pfh2265fn7kmzb0lr8-azure-sdk-for-cpp-storage-files-datalake-12.13.0.drv', '/nix/store/y8pbyxr14fx8kl4b6iiivbzlwf3n7yc8-azure-sdk-for-cpp-storage-files-shares-12.15.0.drv' failed
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477487
base-commit: 2817f6e08fefa49fd1ed0fedcad5652812b676c3
