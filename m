From: "cboecking" <cboecking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Wed, 12 Nov 2025 03:26:02 +0000
Message-ID: <458947.c3519725843@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#issuecomment-3519725843
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough review @yzhou216! I've addressed all your feedback:

**Maintainer commits:**
- ✅ Split into separate commits (one per maintainer)
  - `a378b1a` - maintainers: add cablehead
  - `e0894c85` - maintainers: add cboecking

**Code improvements (squashed into init commit `fedf50e9`):**
- ✅ Use `finalAttrs` pattern for `buildRustPackage`
- ✅ Change `stdenv` to `stdenvNoCC`
- ✅ Use `libclang` from top-level instead of `llvmPackages`
- ✅ Use `tag` instead of `rev` in `fetchFromGitHub`
- ✅ Fix libclang setup with proper `nativeBuildInputs` and `env` structure
- ✅ Use `finalAttrs.version` in changelog URL
- ✅ Remove `platforms` line (handled by `buildRustPackage`)
- ✅ Improved test disabling comment with investigation details

**Testing:**
Regarding selective test disabling: I investigated the test suite and found that most tests require sandbox-incompatible operations (network access for integration tests, filesystem writes for handler tests). Only `test_engine` could run in sandbox, but selective enablement would add maintenance burden with limited value. I've updated the comment to document this.

Package builds successfully on x86_64-linux. Ready for re-review!
