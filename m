From: "TheLubab" <TheLubab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocksdb: refactor and update to 11.8.1
Date: Mon, 19 Oct 2026 19:54:30 +0000
Message-ID: <576026.c6275974106@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026#issuecomment-6275974106
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576026`
Commit: `a4673dafbd5c5721d5f165258aa5c1fffbd9edf9`

---
### `x86_64-linux`

  ⏩ 3 packages present in ofBorg's evaluation, but not found in the checkout:

- rocksdb_6_23
- rocksdb_7_10
- rocksdb_8_11

  ❌ 9 packages failed to build:

- autotier
- matrix-conduit
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb
- blockstream-electrs

  ✅ 12 packages built:

- kvrocks
- polkadot
- haskellPackages.rocksdb-haskell-jprupp
- rocksdb
- rocksdb_10_10
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-query
- solana-agave
- solana-cli
- haskellPackages.haskoin-node
- prometheus-kvrocks-exporter
- haskellPackages.haskoin-store

---

Error logs: `x86_64-linux`

autotier
<pre>      |                  ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
  • there are 2 candidates
In file included from src/incl/tier.hpp:26,
                 from src/incl/TierEngine/components/base.hpp:24,
                 from src/incl/TierEngine/components/database.hpp:22,
                 from src/impl/autotierfs/TierEngine/components/database.cpp:20:
    • candidate 1: &#x27;static rocksdb::Status rocksdb::DB::Open(const rocksdb::Options&amp;, const std::string&amp;, std::unique_ptr&lt;rocksdb::DB&gt;*)&#x27;
      /nix/store/1wvwa0q3d0rxh4xzjhn43isaj5zwlqnk-rocksdb-11.8.1/include/rocksdb/db.h:167:17:
        167 |   static Status Open(const Options&amp; options, const std::string&amp; name,
            |                 ^~~~
      • no known conversion for argument 3 from &#x27;rocksdb::DB**&#x27; to &#x27;std::unique_ptr&lt;rocksdb::DB&gt;*&#x27;
        /nix/store/1wvwa0q3d0rxh4xzjhn43isaj5zwlqnk-rocksdb-11.8.1/include/rocksdb/db.h:168:43:
          168 |                      std::unique_ptr&lt;DB&gt;* dbptr);
              |                      ~~~~~~~~~~~~~~~~~~~~~^~~~~
    • candidate 2: &#x27;static rocksdb::Status rocksdb::DB::Open(const rocksdb::DBOptions&amp;, const std::string&amp;, const std::vector&lt;rocksdb::ColumnFamilyDescriptor&gt;&amp;, std::vector&lt;rocksdb::ColumnFamilyHandle*&gt;*, std::unique_ptr&lt;rocksdb::DB&gt;*)&#x27;
      /nix/store/1wvwa0q3d0rxh4xzjhn43isaj5zwlqnk-rocksdb-11.8.1/include/rocksdb/db.h:184:17:
        184 |   static Status Open(const DBOptions&amp; db_options, const std::string&amp; name,
            |                 ^~~~
      • candidate expects 5 arguments, 3 provided
make: *** [makefile:49: build/autotierfs/TierEngine/components/database.o] Error 1</pre>

matrix-conduit
<pre>56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/rust-librocksdb-sys-2d41a96197778dd4/out/bindings.rs:3:188069
   |
 3 | ...mut * mut libc :: c_char) ; } extern &quot;C&quot; { pub fn rocksdb_slicetransform_create (state : * mut libc :: c_void , destructor : :: s...
   |                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: remove the extra argument
   |
55 -                 None,
56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling opentelemetry-otlp v0.29.0
Some errors have detailed explanations: E0061, E0425.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `rust-rocksdb` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

stalwart-enterprise
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-c75e5812ba44f4b3/out/bindings.rs:3:194362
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

stalwart_0_16
<pre>56 -                 Some(slice_transform_name_callback),
55 +                 None,
   |

   Compiling pem v3.0.6
   Compiling password-hash v0.5.0
   Compiling hybrid-array v0.3.1
   Compiling virtue v0.0.18
   Compiling jiff-core v0.1.1
   Compiling decancer v3.3.3
   Compiling prometheus v0.14.0
   Compiling icu_calendar_data v2.3.0
   Compiling base32 v0.5.1
   Compiling web-time v1.1.0
   Compiling totp-rs v6.0.0
   Compiling cfb v0.14.0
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
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/surrealdb-librocksdb-sys-068516a6b0cc7a41/out/bindings.rs:3:194362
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
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-40315d814ec24dc1/out/bindings.rs:3:188069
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
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-530ae9c7aa1d3abe/out/bindings.rs:3:194362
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

blockstream-electrs
<pre>...
56 |                 Some(slice_transform_name_callback),
   |                 ----------------------------------- unexpected argument #6 of type `Option&lt;unsafe extern &quot;C&quot; fn(*mut c_void) -&gt; *const i8 {slice_transform_name_callback}&gt;`
   |
note: function defined here
  --&gt; /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-eee31c74f7aee722/out/bindings.rs:3:194362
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
