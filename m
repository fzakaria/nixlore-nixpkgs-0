From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: add `meta.pkgConfigModules`, split outputs
Date: Thu, 10 Sep 2026 23:21:12 +0000
Message-ID: <560607.c5626754277@nixpkgs.nixlore.dev>
In-Reply-To: <560607@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607#issuecomment-5626754277
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `protobuf-c`:

```
Running phase: buildPhase
build flags: SHELL=/nix/store/idnyqaaix26szkvhs1mjgi7990jajz9a-bash-5.3p15/bin/bash
  GEN      protobuf-c/protobuf-c.pb.cc
google/protobuf/descriptor.proto: File not found.
protobuf-c/protobuf-c.proto:31:1: Import "google/protobuf/descriptor.proto" was not found or had errors.
protobuf-c/protobuf-c.proto:60:8: "google.protobuf.FileOptions" is not defined.
protobuf-c/protobuf-c.proto:75:8: "google.protobuf.MessageOptions" is not defined.
protobuf-c/protobuf-c.proto:84:8: "google.protobuf.FieldOptions" is not defined.
make: *** [Makefile:2786: protobuf-c/protobuf-c.pb.cc] Error 1
```

> It is introducing protobuf.passthru.tests.pkg-config.

Yeah, I guess it can't break something that didn't exist before :). But here's the error:

```
this derivation will be built:
  /nix/store/29g09acjrsczsfqy20n48jvkh72kyasa-check-pkg-config-protobuf.drv
building '/nix/store/29g09acjrsczsfqy20n48jvkh72kyasa-check-pkg-config-protobuf.drv'...
checking pkg-config module protobuf in /nix/store/165wvm9qklsh1aafwh2fjlvqqsc1k0vs-protobuf-36.1-dev
ℹ️ pkg-config module protobuf exists at version 36.1.0 != 36.1 (drv version)
checking pkg-config module protobuf_lite in /nix/store/165wvm9qklsh1aafwh2fjlvqqsc1k0vs-protobuf-36.1-dev
Package protobuf_lite was not found in the pkg-config search path.
Perhaps you should add the directory containing `protobuf_lite.pc'
to the PKG_CONFIG_PATH environment variable
No package 'protobuf_lite' found
❌ pkg-config module protobuf_lite was not found
checking pkg-config module utf8_range in /nix/store/165wvm9qklsh1aafwh2fjlvqqsc1k0vs-protobuf-36.1-dev
ℹ️ pkg-config module utf8_range exists at version 1.0 != 36.1 (drv version)
checking pkg-config module upb in /nix/store/165wvm9qklsh1aafwh2fjlvqqsc1k0vs-protobuf-36.1-dev
ℹ️ pkg-config module upb exists at version 36.1.0 != 36.1 (drv version)
1 modules not found
These modules were available in the input propagation closure:
absl_log_internal_check_op                  absl_log_internal_check_op - Abseil log_internal_check_op library
absl_absl_check                             absl_absl_check - Abseil absl_check library
absl_strerror                               absl_strerror - Abseil strerror library
absl_spinlock_wait                          absl_spinlock_wait - Abseil spinlock_wait library
protobuf                                    Protocol Buffers - Google's Data Interchange Format
absl_time_zone                              absl_time_zone - Abseil time_zone library
absl_graphcycles_internal                   absl_graphcycles_internal - Abseil graphcycles_internal library
absl_random_internal_entropy_pool           absl_random_internal_entropy_pool - Abseil random_internal_entropy_pool library
absl_prefetch                               absl_prefetch - Abseil prefetch library
absl_common_policy_traits                   absl_common_policy_traits - Abseil common_policy_traits library
upb                                         Protocol Buffers - Google's Data Interchange Format
utf8_range                                  UTF8 Range - Google's UTF8 Library
absl_random_distributions                   absl_random_distributions - Abseil random_distributions library
[...1 bajillion absl modules omitted]
3 version mismatches
```
