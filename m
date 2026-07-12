From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 10.10.1 -> 11.0.4
Date: Sun, 12 Jul 2026 22:30:58 +0000
Message-ID: <541089.c4953030464@nixpkgs.nixlore.dev>
In-Reply-To: <541089@nixpkgs.nixlore.dev>
References: <541089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541089#issuecomment-4953030464
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541089`
Commit: `6974d9f5a70cbcdd4b608c59b9f830ee37e8ca6b`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- autotier
- blockstream-electrs
- matrix-conduit
- polkadot
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

  :white_check_mark: 10 packages built:

- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- prometheus-kvrocks-exporter
- rocksdb
- solana-agave
- solana-cli

---

Error logs: `x86_64-linux`

autotier
<pre>src/impl/autotierfs/TierEngine/components/database.cpp: In member function &#x27;void TierEngineDatabase::open_db()&#x27;:
src/impl/autotierfs/TierEngine/components/database.cpp:49:35: error: no matching function for call to &#x27;rocksdb::DB::Open(rocksdb::Options&amp;, std::string&amp;, rocksdb::DB**)&#x27;
   49 |         status = rocksdb::DB::Open(options, db_path, &amp;db_ptr);
      |                  ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
src/impl/autotierfs/TierEngine/components/database.cpp:49:35: note: there are 2 candidates
In file included from src/incl/tier.hpp:26,
                 from src/incl/TierEngine/components/base.hpp:24,
                 from src/incl/TierEngine/components/database.hpp:22,
                 from src/impl/autotierfs/TierEngine/components/database.cpp:20:
/nix/store/c8dwf3nhh0j9d7m3lv64blfglipsa9pf-rocksdb-11.0.4/include/rocksdb/db.h:139:17: note: candidate 1: &#x27;static rocksdb::Status rocksdb::DB::Open(const rocksdb::Options&amp;, const std::string&amp;, std::unique_ptr&lt;rocksdb::DB&gt;*)&#x27;
  139 |   static Status Open(const Options&amp; options, const std::string&amp; name,
      |                 ^~~~
/nix/store/c8dwf3nhh0j9d7m3lv64blfglipsa9pf-rocksdb-11.0.4/include/rocksdb/db.h:140:43: note: no known conversion for argument 3 from &#x27;rocksdb::DB**&#x27; to &#x27;std::unique_ptr&lt;rocksdb::DB&gt;*&#x27;
  140 |                      std::unique_ptr&lt;DB&gt;* dbptr);
      |                      ~~~~~~~~~~~~~~~~~~~~~^~~~~
/nix/store/c8dwf3nhh0j9d7m3lv64blfglipsa9pf-rocksdb-11.0.4/include/rocksdb/db.h:156:17: note: candidate 2: &#x27;static rocksdb::Status rocksdb::DB::Open(const rocksdb::DBOptions&amp;, const std::string&amp;, const std::vector&lt;rocksdb::ColumnFamilyDescriptor&gt;&amp;, std::vector&lt;rocksdb::ColumnFamilyHandle*&gt;*, std::unique_ptr&lt;rocksdb::DB&gt;*)&#x27;
  156 |   static Status Open(const DBOptions&amp; db_options, const std::string&amp; name,
      |                 ^~~~
/nix/store/c8dwf3nhh0j9d7m3lv64blfglipsa9pf-rocksdb-11.0.4/include/rocksdb/db.h:156:17: note: candidate expects 5 arguments, 3 provided
make: *** [makefile:49: build/autotierfs/TierEngine/components/database.o] Error 1</pre>

blockstream-electrs
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-4bbf59c6e31b1b80/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

matrix-conduit
<pre>   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/rust-librocksdb-sys-40072a5f75f8feb0/out/bindings.rs:3:152015
   |
 3 | ...mut * mut libc :: c_char) ; } extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling hyper v1.6.0
   Compiling tracing-opentelemetry v0.30.0
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rust-rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

polkadot
<pre>            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_free_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: /build/source/target/x86_64-unknown-linux-gnu/production/wbuild/westend-runtime/target/wasm32v1-none/production/deps/westend_runtime.westend_runtime.2c14d0fd2eb790ba-cgu.0.rcgu.o: undefined symbol: ext_allocator_malloc_version_1
            lld: error: too many errors emitted, stopping now (use -error-limit=0 to see all errors)

  error: could not compile `westend-runtime-blob` (lib) due to 1 previous error</pre>

stalwart-enterprise
<pre>56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-46a04df9ad8d9699/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling azure_storage v0.21.0
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

stalwart_0_15
<pre>   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-46a04df9ad8d9699/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling p384 v0.13.1
   Compiling p256 v0.13.2
   Compiling proc_macros v0.15.5 (/build/source/crates/utils/proc-macros)
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

stalwart_0_16
<pre>  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-e219650f711b64b0/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling cbc v0.2.1
   Compiling tungstenite v0.29.0
   Compiling chacha20poly1305 v0.10.1
   Compiling hkdf v0.13.0
   Compiling zxcvbn v3.1.1
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

surrealdb
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/surrealdb-librocksdb-sys-a9afc677d747cefe/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `surrealdb-rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

zenoh-backend-filesystem
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-dfd11ecea70466ee/out/bindings.rs:3:152015
   |
 3 | ...mut * mut libc :: c_char) ; } extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

zenoh-backend-rocksdb
<pre>   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-b48ae3bd03883abf/out/bindings.rs:3:156789
   |
 3 | ...ut libc :: c_char) ; } unsafe extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling zenoh-link v1.9.0
   Compiling zenoh-transport v1.9.0
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
