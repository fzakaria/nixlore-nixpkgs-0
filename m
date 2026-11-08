From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.18 -> 0.19
Date: Sun, 08 Nov 2026 15:04:43 +0000
Message-ID: <560095.c6723099434@nixpkgs.nixlore.dev>
In-Reply-To: <560095@nixpkgs.nixlore.dev>
References: <560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560095#issuecomment-6723099434
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this update may have caused some builds to fail which treat warnings as errors, for example #584955

```
In file included from /nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/json.h:33,
                 from /build/source/libdnf5/utils/bootc.cpp:27:
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:448:36: error: 'lh_entry* lh_entry_prev(const lh_entry*)' defined but not used [-Werror=unused-function]
  448 | static _LH_INLINE struct lh_entry *lh_entry_prev(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:438:36: error: 'lh_entry* lh_entry_next(const lh_entry*)' defined but not used [-Werror=unused-function]
  438 | static _LH_INLINE struct lh_entry *lh_entry_next(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:428:24: error: 'void lh_entry_set_val(lh_entry*, void*)' defined but not used [-Werror=unused-function]
  428 | static _LH_INLINE void lh_entry_set_val(struct lh_entry *e, void *newval)
      |                        ^~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:419:25: error: 'void* lh_entry_v(const lh_entry*)' defined but not used [-Werror=unused-function]
  419 | static _LH_INLINE void *lh_entry_v(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:408:23: error: 'int lh_entry_k_is_constant(const lh_entry*)' defined but not used [-Werror=unused-function]
  408 | static _LH_INLINE int lh_entry_k_is_constant(const struct lh_entry *e)
      |                       ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:398:25: error: 'void* lh_entry_k(const lh_entry*)' defined but not used [-Werror=unused-function]
  398 | static _LH_INLINE void *lh_entry_k(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:376:33: error: 'long unsigned int lh_get_hash(const lh_table*, const void*)' defined but not used [-Werror=unused-function]
  376 | static _LH_INLINE unsigned long lh_get_hash(const struct lh_table *t, const void *k)
      |                                 ^~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:360:36: error: 'lh_entry* lh_table_head(const lh_table*)' defined but not used [-Werror=unused-function]
  360 | static _LH_INLINE struct lh_entry *lh_table_head(const lh_table *t)
      |                                    ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libdnf5/CMakeFiles/libdnf5_obj.dir/build.make:2011: libdnf5/CMakeFiles/libdnf5_obj.dir/utils/bootc.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/json.h:33,
                 from /build/source/libdnf5/transaction/transaction_sr.cpp:27:
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:448:36: error: 'lh_entry* lh_entry_prev(const lh_entry*)' defined but not used [-Werror=unused-function]
  448 | static _LH_INLINE struct lh_entry *lh_entry_prev(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:438:36: error: 'lh_entry* lh_entry_next(const lh_entry*)' defined but not used [-Werror=unused-function]
  438 | static _LH_INLINE struct lh_entry *lh_entry_next(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:428:24: error: 'void lh_entry_set_val(lh_entry*, void*)' defined but not used [-Werror=unused-function]
  428 | static _LH_INLINE void lh_entry_set_val(struct lh_entry *e, void *newval)
      |                        ^~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:419:25: error: 'void* lh_entry_v(const lh_entry*)' defined but not used [-Werror=unused-function]
  419 | static _LH_INLINE void *lh_entry_v(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:408:23: error: 'int lh_entry_k_is_constant(const lh_entry*)' defined but not used [-Werror=unused-function]
  408 | static _LH_INLINE int lh_entry_k_is_constant(const struct lh_entry *e)
      |                       ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:398:25: error: 'void* lh_entry_k(const lh_entry*)' defined but not used [-Werror=unused-function]
  398 | static _LH_INLINE void *lh_entry_k(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:376:33: error: 'long unsigned int lh_get_hash(const lh_table*, const void*)' defined but not used [-Werror=unused-function]
  376 | static _LH_INLINE unsigned long lh_get_hash(const struct lh_table *t, const void *k)
      |                                 ^~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:360:36: error: 'lh_entry* lh_table_head(const lh_table*)' defined but not used [-Werror=unused-function]
  360 | static _LH_INLINE struct lh_entry *lh_table_head(const lh_table *t)
      |                                    ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libdnf5/CMakeFiles/libdnf5_obj.dir/build.make:1983: libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_sr.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1761: libdnf5/CMakeFiles/libdnf5_obj.dir/all] Error 2
```
