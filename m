From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_rocksdb_10.10.1_=E2=86=92_11.1.2?=
Date: Tue, 30 Jun 2026 02:58:17 +0000
Message-ID: <536878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536878
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

rocksdb

### Upstream version

11.1.2

### Nixpkgs version

10.10.1

### Changelog

https://github.com/facebook/rocksdb/releases/tag/v11.1.2

### Additional context

I am aware of these existing PRs -- #507793 , #536573 . However, the former is updating to an older release. The latter is using the latest release however merging it as-is will break several packages due to this error:
```
error[E0425]: cannot find function `rocksdb_options_set_skip_checking_sst_file_sizes_on_db_open` in crate `ffi`
    --> /nix/var/nix/builds/nix-73047-622872127/matrix-conduit-0.10.12-vendor/source-registry-0/rust-rocksdb-0.41.0/src/db_options.rs:2787:18
     |
2787 |             ffi::rocksdb_options_set_skip_checking_sst_file_sizes_on_db_open(
     |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`

error[E0061]: this function takes 5 arguments but 6 arguments were supplied
  --> /nix/var/nix/builds/nix-73047-622872127/matrix-conduit-0.10.12-vendor/source-registry-0/rust-rocksdb-0.41.0/src/slice_transform.rs:49:13
   |
49 |             ffi::rocksdb_slicetransform_create(
   |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option<unsafe extern "C" fn(*mut c_void) -> *const i8 {slice_transfor>
   |
note: function defined here
  --> /nix/var/nix/builds/nix-73047-622872127/source/target/aarch64-apple-darwin/release/build/rust-librocksdb-sys-ef1bb6828368fcba/out/bindings.rs:3:163851
   |
 3 | ...mut * mut libc :: c_char) ; } extern "C" { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling serde_yaml v0.9.34+deprecated
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rust-rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
```
Per local `nixpkgs-review` and cross referencing with https://github.com/NixOS/nixpkgs/pull/507793#issue-4222129909, the list of packages that are incompatible with version `11.x.y` of `rocksdb` are as follows:
```
autotier
matrix-conduit
solana-cli
stalwart
stalwart-enterprise
stalwart_0_16
surrealdb
zenoh-backend-filesystem
zenoh-backend-rocksdb
```
Seems this is a recurring issue with rocksdb, as I do see these available:

* rocksdb_6_23
* rocksdb_7_10
* rocksdb_8_3
* rocksdb_8_11
* rocksdb_9_10

So going forward just need to complete these steps (in order):

1. new alias for `rocksdb_10_10`
2. update packages using `rocksdb` with `rocksdb_10_10`
3. (get rid of unused rocksdb_ * versions)
4. can safely merge #536573 and close #507793

### Notify maintainers

@adevress

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536878
