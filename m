From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: ignore structured attrs for source epoch
Date: Wed, 11 Nov 2026 14:29:36 +0000
Message-ID: <586202.c6798530298@nixpkgs.nixlore.dev>
In-Reply-To: <586202@nixpkgs.nixlore.dev>
References: <586202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586202#issuecomment-6798530298
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npb` results for building `stdenv` + (with an overlay) `tests.stdenv`.

Second overlay to work around #582038

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 4fe25e12eb9f4c744966dd3de5a05246cf098601 → e8bd89fc4a1adc50b4353badc9be2ff50631a5ff

Expand this for a reproducible command.
```sh
npb --base 4fe25e12eb9f4c744966dd3de5a05246cf098601 --head e8bd89fc4a1adc50b4353badc9be2ff50631a5ff --overlay 'final: prev: { stdenv = prev.stdenv // { tests = prev.stdenv.tests // final.tests.stdenv; }; }' --overlay 'final: prev: { tzdata = prev.tzdata.overrideAttrs { doCheck = false; }; }' -p stdenv -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 88 packages (87 unique)
- `stdenv.tests.darwin-libiconv-alias`
- `stdenv.tests.ensure-no-execve-in-setup-sh`
- `stdenv.tests.hooks.compress-man-pages`
- `stdenv.tests.hooks.make-symlinks-relative` = `stdenv.tests.structuredAttrsByDefault.hooks.make-symlinks-relative`
- `stdenv.tests.hooks.move-docs`
- `stdenv.tests.hooks.move-lib64`
- `stdenv.tests.hooks.move-sbin`
- `stdenv.tests.hooks.no-broken-symlinks.fail-broken-symlinks-absolute`
- `stdenv.tests.hooks.no-broken-symlinks.fail-broken-symlinks-relative`
- `stdenv.tests.hooks.no-broken-symlinks.fail-dangling-symlink-absolute`
- `stdenv.tests.hooks.no-broken-symlinks.fail-dangling-symlink-relative`
- `stdenv.tests.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute`
- `stdenv.tests.hooks.no-broken-symlinks.fail-reflexive-symlink-relative`
- `stdenv.tests.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed`
- `stdenv.tests.hooks.no-broken-symlinks.pass-valid-symlink-absolute`
- `stdenv.tests.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute`
- `stdenv.tests.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative`
- `stdenv.tests.hooks.no-broken-symlinks.pass-valid-symlink-relative`
- `stdenv.tests.hooks.patch-shebangs`
- `stdenv.tests.hooks.prune-libtool-files`
- `stdenv.tests.hooks.reproducible-builds`
- `stdenv.tests.hooks.set-source-date-epoch-to-latest`
- `stdenv.tests.inputDerivationRequiredSystemFeatures`
- `stdenv.tests.outputs-no-out`
- `stdenv.tests.structuredAttrsByDefault.hooks.compress-man-pages`
- `stdenv.tests.structuredAttrsByDefault.hooks.move-docs`
- `stdenv.tests.structuredAttrsByDefault.hooks.move-lib64`
- `stdenv.tests.structuredAttrsByDefault.hooks.move-sbin`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-absolute-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-all-broken-symlinks-relative-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-absolute-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-unreadable-symlink-relative-allowed`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative`
- `stdenv.tests.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative`
- `stdenv.tests.structuredAttrsByDefault.hooks.patch-shebangs`
- `stdenv.tests.structuredAttrsByDefault.hooks.prune-libtool-files`
- `stdenv.tests.structuredAttrsByDefault.hooks.reproducible-builds`
- `stdenv.tests.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest`
- `stdenv.tests.structuredAttrsByDefault.test-cc-wrapper-substitutions`
- `stdenv.tests.structuredAttrsByDefault.test-concat-strings-sep`
- `stdenv.tests.structuredAttrsByDefault.test-concat-to`
- `stdenv.tests.structuredAttrsByDefault.test-golden-example-structuredAttrs`
- `stdenv.tests.structuredAttrsByDefault.test-prepend-append-to-var`
- `stdenv.tests.structuredAttrsByDefault.test-structured-env-attrset`
- `stdenv.tests.succeedOnFailure`
- `stdenv.tests.test-cc-wrapper-substitutions`
- `stdenv.tests.test-concat-strings-sep`
- `stdenv.tests.test-concat-to`
- `stdenv.tests.test-env-attrset`
- `stdenv.tests.test-inputDerivation-allowedReferences`
- `stdenv.tests.test-inputDerivation-allowedRequisites`
- `stdenv.tests.test-inputDerivation-disallowedReferences`
- `stdenv.tests.test-inputDerivation-disallowedRequisites`
- `stdenv.tests.test-inputDerivation-fixed-output`
- `stdenv.tests.test-inputDerivation-structured-allowedReferences`
- `stdenv.tests.test-inputDerivation-structured-allowedRequisites`
- `stdenv.tests.test-inputDerivation-structured-disallowedReferences`
- `stdenv.tests.test-inputDerivation-structured-disallowedRequisites`
- `stdenv.tests.test-inputDerivation-structured`
- `stdenv.tests.test-inputDerivation`
- `stdenv.tests.test-prepend-append-to-var`
- `stdenv.tests.test-structured-env-attrset`
- `stdenv.tests.tests-stdenv-gcc-stageCompare`
- `stdenv`
