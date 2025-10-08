From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb-7.0.22
Date: Wed, 08 Oct 2025 22:10:31 +0000
Message-ID: <450088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450088
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I have enabled services.unifi.enable = true;

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Generating library build/nixos/mongo/db/storage/libstorage_change_lock.a
Skipping ranlib for thin archive build/nixos/mongo/db/storage/libstorage_change_lock.a
Compiling build/nixos/mongo/db/server_options_general_gen.o
src/mongo/util/pcre.cpp:68:40: error: ‘PCRE2_ERROR_CONDITION_ATOMIC_ASSERTION_EXPECTED’ was not declared in this scope; did you mean ‘PCRE2_ERROR_CONDITION_ASSERTION_EXPECTED’?
   68 | #define X_(name) std::pair{Errc::name, PCRE2_##name},
      |                                        ^~~~~~
src/mongo/util/pcre.h:158:5: note: in expansion of macro ‘X_’
  158 |     X(ERROR_CONDITION_ATOMIC_ASSERTION_EXPECTED) \
      |     ^
src/mongo/util/pcre.cpp:69:31: note: in expansion of macro ‘MONGO_PCRE_ERROR_EXPAND_TABLE_’
   69 | constexpr std::array errTable{MONGO_PCRE_ERROR_EXPAND_TABLE_(X_)};
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Compiling build/nixos/mongo/db/s/config/configsvr_check_metadata_consistency_command.o
src/mongo/logv2/plain_formatter.cpp: In member function ‘void mongo::logv2::PlainFormatter::operator()(const boost::log::v2s_mt_posix::record_view&, fmt::v7::memory_buffer&) const’:
src/mongo/logv2/plain_formatter.cpp:141:17: warning: possibly dangling reference to a temporary [-Wdangling-reference]
  141 |     const auto& attrs = extract<TypeErasedAttributeStorage>(attributes::attributes(), rec).get();
      |                 ^~~~~
src/mongo/logv2/plain_formatter.cpp:141:95: note: the temporary was destroyed at the end of the full expression ‘boost::log::v2s_mt_posix::extract<mongo::logv2::TypeErasedAttributeStorage>((* & mongo::logv2::attributes::attributes()), (* & rec)).boost::log::v2s_mt_posix::value_ref<mongo::logv2::TypeErasedAttributeStorage, void>::boost::log::v2s_mt_posix::aux::singular_ref<mongo::logv2::TypeErasedAttributeStorage, void>.boost::log::v2s_mt_posix::aux::singular_ref<mongo::logv2::TypeErasedAttributeStorage, void>::get()’
  141 |     const auto& attrs = extract<TypeErasedAttributeStorage>(attributes::attributes(), rec).get();
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
scons: *** [build/nixos/mongo/util/pcre.o] Error 1
In file included from src/mongo/db/catalog/util/partitioned.h:43,
                 from src/mongo/db/query/partitioned_cache.h:32,
                 from src/mongo/db/query/query_stats/query_stats_on_parameter_change.h:34,
                 from build/nixos/mongo/db/query/query_knobs_gen.h:29,
                 from src/mongo/db/pipeline/javascript_execution.h:36,
                 from src/mongo/db/pipeline/expression_context.h:46,
                 from src/mongo/db/pipeline/granularity_rounder.h:38,
                 from src/mongo/db/pipeline/granularity_rounder_preferred_numbers.cpp:32:
src/mongo/util/aligned.h:170:88: warning: use of ‘std::hardware_destructive_interference_size’ [-Winterference-size]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.10, NixOS, 25.11 (Xantusia), 25.11.20251006.8913c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/pjb949sp1v88kps52d0bkvq00phmdzsz-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450088
