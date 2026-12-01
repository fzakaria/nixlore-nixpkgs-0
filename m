From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl_3_6: backport security patches for 2026-12-01
Date: Tue, 01 Dec 2026 16:33:49 +0000
Message-ID: <596169.patch.ab60516b64e1@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169/commits/ab60516b64e12e42b6cf590a809866df74b197fa
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://openssl-library.org/news/vulnerabilities/#2026 for
individual vulnerability details. most fixes are fetched from the 3.5
branch with `curl -o`. additionally, CVE-2026-120667 was backported from
the 4.0 branch, along with an additional change to make it apply
cleanly.

also see openssl 3.5.10 changelog: https://github.com/openssl/openssl/releases/tag/openssl-3.5.10.

manual adjustments:
- CVE-2026-107496.patch: added `(int)` to surrounding lines to accomodate
  https://github.com/openssl/openssl/commit/a3af1c036cd25da58017d59a375f7de8ccbd9fd8
- CVE-2026-120667.patch: needed an additional prerequisite check, and
  manual conflict resolution for the ASN1_R_TOO_LONG error code check

Co-authored-by: Stefan Nürnberger <stefan.nuernberger@cyberus-technology.de>
Not-cherry-picked-because: unstable dropped openssl 3.6
---
 .../openssl/3.6/CVE-2026-107493.patch         | 217 ++++++++++
 .../openssl/3.6/CVE-2026-107494.patch         |  89 +++++
 .../openssl/3.6/CVE-2026-107496.patch         |  96 +++++
 .../openssl/3.6/CVE-2026-120666.patch         |  50 +++
 .../openssl/3.6/CVE-2026-120667-prep.patch    | 135 +++++++
 .../openssl/3.6/CVE-2026-120667.patch         | 239 +++++++++++
 .../openssl/3.6/CVE-2026-121482.patch         | 371 ++++++++++++++++++
 .../openssl/3.6/CVE-2026-124709.patch         |  78 ++++
 .../openssl/3.6/CVE-2026-35190.patch          | 114 ++++++
 .../openssl/3.6/CVE-2026-84785.patch          | 212 ++++++++++
 .../openssl/3.6/CVE-2026-84786.patch          | 168 ++++++++
 .../openssl/3.6/CVE-2026-88822.patch          |  49 +++
 .../openssl/3.6/CVE-2026-88823.patch          |  77 ++++
 .../openssl/3.6/CVE-2026-95691.patch          | 200 ++++++++++
 .../openssl/3.6/CVE-2026-95692.patch          |  52 +++
 .../development/libraries/openssl/default.nix |  18 +
 16 files changed, 2165 insertions(+)
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-107493.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-107494.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-107496.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-120666.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-120667-prep.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-120667.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-121482.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-124709.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-35190.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-84785.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-84786.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-88822.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-88823.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-95691.patch
 create mode 100644 pkgs/development/libraries/openssl/3.6/CVE-2026-95692.patch

diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-107493.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-107493.patch
new file mode 100644
index 000000000000..9d8bcfd028aa
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-107493.patch
@@ -0,0 +1,217 @@
+From c8f6d04f8e6d40b1bf83334e4a2ec9daf5943a3d Mon Sep 17 00:00:00 2001
+From: Viktor Dukhovni <viktor@openssl.org>
+Date: Thu, 12 Nov 2026 01:26:06 +1100
+Subject: [PATCH] Fix PEM_X509_INFO_read_bio_ex() failure with a
+ caller-supplied stack
+
+When the caller passes in an existing stack and reading fails part
+way, the error path freed every entry in that stack, including
+the ones the caller already had, but left them in the stack.
+Freeing the stack afterwards then freed those entries a second
+time.
+
+On failure, remove and free only the entries added by this call.
+The caller's original entries are left untouched.
+
+Add tests for a failing append, a failing append after some entries
+were added, and a successful append.
+
+Fixes: CVE-2026-107493
+Co-authored-by: Pocs Norbert <norbertpocs0@gmail.com>
+Assisted-by: Claude Code:claude-sonnet-5-5
+Reviewed-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Reviewed-by: Andrew Dinh <andrewd@openssl.org>
+Reviewed-by: Bob Beck <beck@openssl.org>
+Merge-date: Sat Nov 14 04:08:43 2026
+Merged-from: https://github.com/openssl/openssl/pull/33662
+(cherry picked from commit 7174737196dfc563c14719f51f7187dfda90dbe3)
+---
+ crypto/pem/pem_info.c            |  12 +--
+ test/x509_check_cert_pkey_test.c | 127 +++++++++++++++++++++++++++++++
+ 2 files changed, 133 insertions(+), 6 deletions(-)
+
+diff --git a/crypto/pem/pem_info.c b/crypto/pem/pem_info.c
+index 8f38fe058079e..6f27d5444a726 100644
+--- a/crypto/pem/pem_info.c
++++ b/crypto/pem/pem_info.c
+@@ -60,7 +60,7 @@ STACK_OF(X509_INFO) *PEM_X509_INFO_read_bio_ex(BIO *bp, STACK_OF(X509_INFO) *sk,
+     unsigned char *data = NULL;
+     const unsigned char *p;
+     long len, error = 0;
+-    int ok = 0;
++    int ok = 0, preserve_cnt = 0;
+     STACK_OF(X509_INFO) *ret = NULL;
+     unsigned int i, raw, ptype;
+     d2i_of_void *d2i = 0;
+@@ -70,8 +70,10 @@ STACK_OF(X509_INFO) *PEM_X509_INFO_read_bio_ex(BIO *bp, STACK_OF(X509_INFO) *sk,
+             ERR_raise(ERR_LIB_PEM, ERR_R_CRYPTO_LIB);
+             goto err;
+         }
+-    } else
++    } else {
+         ret = sk;
++        preserve_cnt = sk_X509_INFO_num(sk);
++    }
+ 
+     if ((xi = X509_INFO_new()) == NULL)
+         goto err;
+@@ -199,10 +201,8 @@ STACK_OF(X509_INFO) *PEM_X509_INFO_read_bio_ex(BIO *bp, STACK_OF(X509_INFO) *sk,
+ err:
+     X509_INFO_free(xi);
+     if (!ok) {
+-        for (i = 0; ((int)i) < sk_X509_INFO_num(ret); i++) {
+-            xi = sk_X509_INFO_value(ret, i);
+-            X509_INFO_free(xi);
+-        }
++        while (sk_X509_INFO_num(ret) > preserve_cnt)
++            X509_INFO_free(sk_X509_INFO_pop(ret));
+         if (ret != sk)
+             sk_X509_INFO_free(ret);
+         ret = NULL;
+diff --git a/test/x509_check_cert_pkey_test.c b/test/x509_check_cert_pkey_test.c
+index 4c6c0c4fb5faf..a84dbf8a7be1e 100644
+--- a/test/x509_check_cert_pkey_test.c
++++ b/test/x509_check_cert_pkey_test.c
+@@ -133,6 +133,128 @@ static int test_PEM_X509_INFO_read_bio(void)
+     return TEST_int_eq(count, expected);
+ }
+ 
++/*
++ * Counts the X509 objects that were tagged via X509_set_ex_data() and have
++ * since been freed, i.e. whose last reference was dropped.
++ */
++static int x509_ex_idx = -1;
++static int tagged_freed;
++
++static void tagged_free_cb(void *parent, void *ptr, CRYPTO_EX_DATA *ad,
++    int idx, long argl, void *argp)
++{
++    if (ptr != NULL)
++        (*(int *)argp)++;
++}
++
++/*
++ * Build the PEM input for one append test:
++ *
++ * 0: a single malformed certificate (valid PEM armour, invalid DER)
++ * 1: the contents of |file|, then a malformed certificate
++ * 2: the contents of |file| only
++ */
++static BIO *append_input(int idx)
++{
++    static const char malformed[] = "-----BEGIN CERTIFICATE-----\n"
++                                    "MAA=\n"
++                                    "-----END CERTIFICATE-----\n";
++    BIO *mem = NULL, *in = NULL;
++    char buf[4096];
++    int n;
++
++    if (!TEST_ptr(mem = BIO_new(BIO_s_mem())))
++        return NULL;
++    if (idx != 0) {
++        if (!TEST_ptr(in = BIO_new_file(file, "r")))
++            goto err;
++        while ((n = BIO_read(in, buf, sizeof(buf))) > 0)
++            if (!TEST_int_eq(BIO_write(mem, buf, n), n))
++                goto err;
++        BIO_free(in);
++        in = NULL;
++    }
++    if (idx != 2 && !TEST_int_gt(BIO_puts(mem, malformed), 0))
++        goto err;
++    return mem;
++err:
++    BIO_free(in);
++    BIO_free(mem);
++    return NULL;
++}
++
++/*
++ * Appending to a caller-owned stack must leave the entries that were already
++ * in the stack alone when the append fails, and must roll back any entries
++ * added by the failed call.
++ *
++ * To check that the pre-existing entries are not freed, the test holds an
++ * extra reference on the first certificate in the stack.  After the call the
++ * stack must still own its reference, so dropping ours must not free the
++ * certificate, and freeing the stack afterwards must.
++ */
++static int test_PEM_X509_INFO_read_bio_append(int idx)
++{
++    BIO *in = NULL, *mem = NULL;
++    STACK_OF(X509_INFO) *sk = NULL, *ret;
++    X509 *held = NULL;
++    int i, n0, tagged = 0, ok = 0;
++    int expect_ok = (idx == 2);
++
++    tagged_freed = 0;
++    if (!TEST_ptr(in = BIO_new_file(file, "r"))
++        || !TEST_ptr(sk = PEM_X509_INFO_read_bio(in, NULL, NULL, "")))
++        goto err;
++    n0 = sk_X509_INFO_num(sk);
++
++    /* Hold a tagged reference on the first certificate, if there is one. */
++    for (i = 0; i < n0; i++) {
++        X509_INFO *it = sk_X509_INFO_value(sk, i);
++
++        if (it->x509 != NULL) {
++            held = it->x509;
++            if (!TEST_true(X509_up_ref(held))
++                || !TEST_true(X509_set_ex_data(held, x509_ex_idx, held)))
++                goto err;
++            tagged = 1;
++            break;
++        }
++    }
++
++    if (!TEST_ptr(mem = append_input(idx)))
++        goto err;
++    ret = PEM_X509_INFO_read_bio(mem, sk, NULL, "");
++
++    if (expect_ok) {
++        if (!TEST_ptr_eq(ret, sk)
++            || !TEST_int_eq(sk_X509_INFO_num(sk), 2 * n0))
++            goto err;
++    } else {
++        if (!TEST_ptr_null(ret)
++            || !TEST_int_eq(sk_X509_INFO_num(sk), n0))
++            goto err;
++    }
++
++    if (tagged) {
++        /* Our reference must not have been the stack's last one. */
++        X509_free(held);
++        held = NULL;
++        if (!TEST_int_eq(tagged_freed, 0))
++            goto err;
++    }
++    sk_X509_INFO_pop_free(sk, X509_INFO_free);
++    sk = NULL;
++    if (tagged && !TEST_int_eq(tagged_freed, 1))
++        goto err;
++    ok = 1;
++err:
++    X509_free(held);
++    sk_X509_INFO_pop_free(sk, X509_INFO_free);
++    BIO_free(in);
++    BIO_free(mem);
++    return ok;
++}
++
+ const OPTIONS *test_get_options(void)
+ {
+     enum { OPT_TEST_ENUM };
+@@ -165,7 +287,12 @@ int setup_tests(void)
+             return 0;
+         if (!TEST_int_eq(sscanf(num, "%d", &expected), 1))
+             return 0;
++        x509_ex_idx = X509_get_ex_new_index(0, &tagged_freed, NULL, NULL,
++            tagged_free_cb);
++        if (!TEST_int_ge(x509_ex_idx, 0))
++            return 0;
+         ADD_TEST(test_PEM_X509_INFO_read_bio);
++        ADD_ALL_TESTS(test_PEM_X509_INFO_read_bio_append, 3);
+         return 1;
+     }
+ 
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-107494.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-107494.patch
new file mode 100644
index 000000000000..40ac1ab1f7fc
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-107494.patch
@@ -0,0 +1,89 @@
+From 734c6cd7444bdbf589bfec917e47598c1b21ddd3 Mon Sep 17 00:00:00 2001
+From: Alexandr Nedvedicky <sashan@openssl.org>
+Date: Wed, 4 Nov 2026 23:56:33 +0100
+Subject: [PATCH] CVE-2026-107494 QUIC: follow up on unbounded
+ RETIRE_CONNECTION_ID backlog (memory DoS)
+
+The earlier fix for CVE-2026-84784 was not complete.  The QUIC stack
+must ignore NEW_CONNECTION_ID frames which are retransmissions.
+Handling retransmission of NEW_CONNECTION_ID frame as the original
+received earlier enables remote peer to queue unlimitted number
+of RETIRE_CONNECTION_ID frames to control frame queue.
+
+Ignore the retransmissions by returning early
+from ossl_quic_channel_on_new_conn_id() on NEW_CONNECTION_ID frames
+with the same sequence number.
+
+Fixes: CVE-2026-107494
+Fixes: eff046524b97 "Add minimal handling of NEW_CONNECTION_ID frames"
+Complements: 73f897a7e9f0 "CVE-2026-84784 QUIC: unbounded RETIRE_CONNECTION_ID backlog (memory DoS)"
+Reviewed-by: Neil Horman <nhorman@openssl.org>
+Reviewed-by: Bob Beck <beck@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Sun Nov 22 17:41:20 2026
+Merged-from: https://github.com/openssl/openssl/pull/33544
+(cherry picked from commit d6e61952799396d42c73072eaf71e722df9940e4)
+---
+ include/internal/quic_channel.h |  8 ++++++++
+ ssl/quic/quic_channel.c         | 12 ++++++++++++
+ ssl/quic/quic_channel_local.h   |  1 +
+ 3 files changed, 21 insertions(+)
+
+diff --git a/include/internal/quic_channel.h b/include/internal/quic_channel.h
+index 54e8b92298b08..83d4e43cf946b 100644
+--- a/include/internal/quic_channel.h
++++ b/include/internal/quic_channel.h
+@@ -469,6 +469,14 @@ int ossl_quic_bind_channel(QUIC_CHANNEL *ch, const BIO_ADDR *peer,
+ void ossl_ch_reset_rx_state(QUIC_CHANNEL *ch);
+ uint64_t ossl_quic_channel_get_path_challenge_count(const QUIC_CHANNEL *ch);
+ uint64_t ossl_quic_channel_get_path_response_count(const QUIC_CHANNEL *ch);
++/**
++ * ossl_quic_channel_get_on_new_conn_id_handled() is just for testing purposes
++ * @param ch pointer to channel
++ * @returns number of NEW_CONNECTION_ID frames handled. Handling means
++ * how many RETIRE_CONN_ID frames we dispatched on behalf of reception
++ * of NEW_CONNECTION_ID.
++ */
++uint64_t ossl_quic_channel_get_on_new_conn_id_handled(const QUIC_CHANNEL *ch);
+ #endif
+ 
+ #endif
+diff --git a/ssl/quic/quic_channel.c b/ssl/quic/quic_channel.c
+index 94af2d946d208..20a302156d380 100644
+--- a/ssl/quic/quic_channel.c
++++ b/ssl/quic/quic_channel.c
+@@ -3384,6 +3384,13 @@ void ossl_quic_channel_on_new_conn_id(QUIC_CHANNEL *ch,
+         return;
+     }
+ 
++    /*
++     * do nothing if dealing with older NEW_CONN_ID frame or retransmission.
++     */
++    if (new_remote_seq_num == ch->cur_remote_seq_num)
++        return;
++    ch->on_new_conn_id_handled++;
++
+     if (new_remote_seq_num > ch->cur_remote_seq_num) {
+         /* Add new stateless reset token */
+         if (!ossl_quic_srtm_add(ch->srtm, ch, new_remote_seq_num,
+@@ -4126,3 +4133,8 @@ uint64_t ossl_quic_channel_get_path_response_count(const QUIC_CHANNEL *ch)
+ {
+     return ch->path_response_tx;
+ }
++
++uint64_t ossl_quic_channel_get_on_new_conn_id_handled(const QUIC_CHANNEL *ch)
++{
++    return ch->on_new_conn_id_handled;
++}
+diff --git a/ssl/quic/quic_channel_local.h b/ssl/quic/quic_channel_local.h
+index 385dbfb2c4096..d7b02378f3896 100644
+--- a/ssl/quic/quic_channel_local.h
++++ b/ssl/quic/quic_channel_local.h
+@@ -516,6 +516,7 @@ struct quic_channel_st {
+     unsigned int path_challenge_rx;
+     /* number of path response frames sent */
+     unsigned int path_response_tx;
++    uint64_t on_new_conn_id_handled;
+ };
+ 
+ #endif
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-107496.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-107496.patch
new file mode 100644
index 000000000000..cbfb4ee9b2e8
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-107496.patch
@@ -0,0 +1,96 @@
+From a0051cfe699bf5a047bc1c4faef65f80f7987366 Mon Sep 17 00:00:00 2001
+From: Jakub Zelenka <jakub.zelenka@openssl.foundation>
+Date: Wed, 4 Nov 2026 19:36:16 +0100
+Subject: [PATCH] crypto/ec/ec_key.c: Reject invalid group order during key
+ generation
+
+An EC group with order 1 provides no valid private key value.  Passing
+this empty range to BN_priv_rand_range_ex() causes key generation
+to loop indefinitely.
+
+Reject the invalid effective order in the EC key-generation path,
+preserving EC_GROUP_set_generator() compatibility.  Add a regression
+test covering this boundary.
+
+Fixes: CVE-2026-107496
+Resolves: https://github.com/openssl/openssl/issues/33497
+Assisted-by: Codex:gpt-5.6-cyber
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Reviewed-by: Dmitry Belyavskiy <beldmit@gmail.com>
+Reviewed-by: Viktor Dukhovni <viktor@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Sat Nov  7 15:58:07 2026
+Merged-from: https://github.com/openssl/openssl/pull/33554
+(cherry picked from commit a957a4bfc0b9691b20c9036b6ecc110f89f8d15c)
+---
+ crypto/ec/ec_key.c |  5 +++++
+ test/ectest.c      | 33 +++++++++++++++++++++++++++++++++
+ 2 files changed, 38 insertions(+)
+
+diff --git a/crypto/ec/ec_key.c b/crypto/ec/ec_key.c
+index 71f1c63e2ab62..e112cd86027a5 100644
+--- a/crypto/ec/ec_key.c
++++ b/crypto/ec/ec_key.c
+@@ -299,6 +299,11 @@ static int ec_generate_key(EC_KEY *eckey, int pairwise_test)
+             goto err;
+     }
+ 
++    if (BN_cmp(order, BN_value_one()) <= 0) {
++        ERR_raise(ERR_LIB_EC, EC_R_INVALID_GROUP_ORDER);
++        goto err;
++    }
++
+     do
+         if (!BN_priv_rand_range_ex(priv_key, order, 0, ctx))
+             goto err;
+diff --git a/test/ectest.c b/test/ectest.c
+index 1e4ae9c63eda0..2bda8bde0f4be 100644
+--- a/test/ectest.c
++++ b/test/ectest.c
+@@ -2361,6 +2361,38 @@ static int check_ec_key_field_public_range_test(int id)
+     return ret;
+ }
+ 
++static int keygen_invalid_order_test(void)
++{
++    int ret = 0;
++    EC_GROUP *group = NULL;
++    EC_POINT *generator = NULL;
++    EC_KEY *key = NULL;
++    BIGNUM *order = NULL;
++
++    if (!TEST_ptr(group = EC_GROUP_new_by_curve_name(NID_X9_62_prime256v1))
++        || !TEST_ptr(generator = EC_POINT_dup(
++                         EC_GROUP_get0_generator(group), group))
++        || !TEST_ptr(order = BN_new())
++        || !TEST_true(BN_one(order))
++        || !TEST_true(EC_GROUP_set_generator(group, generator, order,
++            BN_value_one()))
++        || !TEST_ptr(key = EC_KEY_new())
++        || !TEST_true(EC_KEY_set_group(key, group))
++        || !TEST_false(EC_KEY_generate_key(key))
++        || !TEST_int_eq(ERR_GET_REASON(ERR_peek_last_error()),
++            EC_R_INVALID_GROUP_ORDER))
++        goto err;
++
++    ret = 1;
++err:
++    ERR_clear_error();
++    BN_free(order);
++    EC_KEY_free(key);
++    EC_POINT_free(generator);
++    EC_GROUP_free(group);
++    return ret;
++}
++
+ /*
+  * Helper for ec_point_hex2point_test
+  *
+@@ -3122,6 +3154,7 @@ int setup_tests(void)
+     ADD_ALL_TESTS(check_named_curve_test, (int)crv_len);
+     ADD_ALL_TESTS(check_named_curve_lookup_test, (int)crv_len);
+     ADD_ALL_TESTS(check_ec_key_field_public_range_test, (int)crv_len);
++    ADD_TEST(keygen_invalid_order_test);
+     ADD_ALL_TESTS(check_named_curve_from_ecparameters, (int)crv_len);
+     ADD_ALL_TESTS(ec_point_hex2point_test, (int)crv_len);
+     ADD_ALL_TESTS(custom_generator_test, (int)crv_len);
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-120666.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-120666.patch
new file mode 100644
index 000000000000..1ba1887ba1cf
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-120666.patch
@@ -0,0 +1,50 @@
+From d48c5f13ade12430eb6ada25224ba04261310c41 Mon Sep 17 00:00:00 2001
+From: Trust-Worthy <jondeveloper0@gmail.com>
+Date: Thu, 8 Oct 2026 20:12:50 -0400
+Subject: [PATCH] AES-SIV: reject AAD after the payload
+
+AES-SIV computes the tag when the payload is processed, but accepted
+AAD passed after it, updating state that is never used, so that AAD
+was not authenticated.  Reject it, as GCM does.
+
+Fixes: CVE-2026-120666
+Assisted-by: Claude:claude-opus-5-5
+Reviewed-by: Billy Bob Brumley <bbb@iki.fi>
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Wed Nov 25 15:24:15 2026
+Merged-from: https://github.com/openssl/openssl/pull/33904
+(cherry picked from commit 95d360af8701a486b6b334513ed33016f4a619ae)
+---
+ providers/implementations/ciphers/cipher_aes_siv_hw.c | 11 ++++++++---
+ 1 file changed, 8 insertions(+), 3 deletions(-)
+
+diff --git a/providers/implementations/ciphers/cipher_aes_siv_hw.c b/providers/implementations/ciphers/cipher_aes_siv_hw.c
+index d24124065e192..7badc7354fa88 100644
+--- a/providers/implementations/ciphers/cipher_aes_siv_hw.c
++++ b/providers/implementations/ciphers/cipher_aes_siv_hw.c
+@@ -13,6 +13,7 @@
+  */
+ #include "internal/deprecated.h"
+ 
++#include <openssl/proverr.h>
+ #include "cipher_aes_siv.h"
+ 
+ static void aes_siv_cleanup(void *vctx);
+@@ -114,9 +115,13 @@ static int aes_siv_cipher(void *vctx, unsigned char *out,
+     if (in == NULL)
+         return ossl_siv128_finish(sctx) == 0;
+ 
+-    /* Deal with associated data */
+-    if (out == NULL)
+-        return (ossl_siv128_aad(sctx, in, len) == 1);
++    if (out == NULL) {
++        if (sctx->final_ret == 0) {
++            ERR_raise(ERR_LIB_PROV, PROV_R_UPDATE_CALL_OUT_OF_ORDER);
++            return 0;
++        }
++        return ossl_siv128_aad(sctx, in, len) == 1;
++    }
+ 
+     if (ctx->enc)
+         return ossl_siv128_encrypt(sctx, in, out, len) > 0;
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-120667-prep.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-120667-prep.patch
new file mode 100644
index 000000000000..c70790d8c228
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-120667-prep.patch
@@ -0,0 +1,135 @@
+From 1de99462c8cfc240d0c75adbf00373a731514972 Mon Sep 17 00:00:00 2001
+From: Bob Beck <beck@openssl.org>
+Date: Sun, 6 Sep 2026 01:15:52 -0600
+Subject: [PATCH 1/2] Discard the cached encoding when it cannot be saved
+
+ossl_asn1_enc_save() frees the old encoding before allocating its
+replacement. A zero input length or a failed allocation left the
+item with a NULL encoding, its old length and a clear modified
+flag, so ossl_asn1_enc_restore() accepted the cache and copied
+from a NULL pointer.
+
+Mark the encoding stale before attempting the save, so a failure
+leaves the item with no cached encoding and the next encode is
+built from its fields.
+
+Reviewed-by: Mounir Idrassi <mounir.idrassi@idrix.fr>
+Reviewed-by: Nikola Pajkovsky <nikolap@openssl.org>
+Merge-date: Thu Sep 17 16:44:29 2026
+Merged-from: https://github.com/openssl/openssl/pull/32686
+
+(cherry picked from commit b2e0db6ac333feeea311b0f7f2aa31badb42d8bf)
+
+Resolved conflicts in test/x509_internal_test.c
+---
+ crypto/asn1/tasn_utl.c    |  9 ++++--
+ test/x509_internal_test.c | 58 +++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 64 insertions(+), 3 deletions(-)
+
+diff --git a/crypto/asn1/tasn_utl.c b/crypto/asn1/tasn_utl.c
+index 5e82a10fbd..9fbe1f0b10 100644
+--- a/crypto/asn1/tasn_utl.c
++++ b/crypto/asn1/tasn_utl.c
+@@ -169,11 +169,14 @@ int ossl_asn1_enc_save(ASN1_VALUE **pval, const unsigned char *in, long inlen,
+     if (enc == NULL)
+         return 1;
+ 
++    /* A failure below leaves the item without a cached encoding */
+     OPENSSL_free(enc->enc);
+-    if (inlen <= 0) {
+-        enc->enc = NULL;
++    enc->enc = NULL;
++    enc->len = 0;
++    enc->modified = 1;
++
++    if (inlen <= 0)
+         return 0;
+-    }
+     if ((enc->enc = OPENSSL_malloc(inlen)) == NULL)
+         return 0;
+     memcpy(enc->enc, in, inlen);
+diff --git a/test/x509_internal_test.c b/test/x509_internal_test.c
+index 4d3b67fb77..037e576f4a 100644
+--- a/test/x509_internal_test.c
++++ b/test/x509_internal_test.c
+@@ -16,6 +16,8 @@
+ #include <openssl/x509v3.h>
+ #include "testutil.h"
+ #include "internal/nelem.h"
++#include "crypto/x509.h"
++#include "../crypto/asn1/asn1_local.h"
+ 
+ /**********************************************************************
+  *
+@@ -170,6 +172,61 @@ static int test_a2i_ipaddress(int idx)
+     return good;
+ }
+ 
++/*
++ * A failed encoding save discards the cached encoding, and the item is
++ * encoded from its fields afterwards.
++ */
++static int test_enc_save_failure(void)
++{
++    EVP_PKEY *pkey = NULL;
++    X509_NAME *name = NULL;
++    X509_CRL *crl = NULL, *copy = NULL;
++    X509_CRL_INFO *info = NULL;
++    ASN1_TIME *tm = NULL;
++    unsigned char *der = NULL, *der_copy = NULL;
++    unsigned char buf[1] = { 0 };
++    int len, len_copy, ret = 0;
++
++    if (!TEST_ptr(pkey = EVP_PKEY_Q_keygen(NULL, NULL, "RSA", (size_t)2048))
++        || !TEST_ptr(name = X509_NAME_new())
++        || !TEST_true(X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
++            (const unsigned char *)"enc save test", -1, -1, 0))
++        || !TEST_ptr(tm = ASN1_TIME_set(NULL, 0))
++        || !TEST_ptr(crl = X509_CRL_new())
++        || !TEST_true(X509_CRL_set_issuer_name(crl, name))
++        || !TEST_true(X509_CRL_set1_lastUpdate(crl, tm))
++        || !TEST_int_gt(X509_CRL_sign(crl, pkey, EVP_sha256()), 0)
++        || !TEST_ptr(copy = X509_CRL_dup(crl))
++        || !TEST_false(copy->crl.enc.modified)
++        || !TEST_ptr(copy->crl.enc.enc))
++        goto err;
++
++    /* A zero input length is a failure */
++    info = &copy->crl;
++    if (!TEST_false(ossl_asn1_enc_save((ASN1_VALUE **)&info, buf, 0,
++            ASN1_ITEM_rptr(X509_CRL_INFO)))
++        || !TEST_ptr_null(copy->crl.enc.enc)
++        || !TEST_int_eq(copy->crl.enc.len, 0)
++        || !TEST_true(copy->crl.enc.modified))
++        goto err;
++
++    if (!TEST_int_gt(len = i2d_X509_CRL(crl, &der), 0)
++        || !TEST_int_gt(len_copy = i2d_X509_CRL(copy, &der_copy), 0)
++        || !TEST_mem_eq(der, (size_t)len, der_copy, (size_t)len_copy))
++        goto err;
++
++    ret = 1;
++err:
++    OPENSSL_free(der_copy);
++    OPENSSL_free(der);
++    X509_CRL_free(copy);
++    X509_CRL_free(crl);
++    ASN1_TIME_free(tm);
++    X509_NAME_free(name);
++    EVP_PKEY_free(pkey);
++    return ret;
++}
++
+ static int ck_purp(ossl_unused const X509_PURPOSE *purpose,
+     ossl_unused const X509 *x, int ca)
+ {
+@@ -223,6 +280,7 @@ int setup_tests(void)
+ {
+     ADD_TEST(test_standard_exts);
+     ADD_ALL_TESTS(test_a2i_ipaddress, OSSL_NELEM(a2i_ipaddress_tests));
++    ADD_TEST(test_enc_save_failure);
+     ADD_TEST(tests_X509_PURPOSE);
+     return 1;
+ }
+-- 
+2.56.0
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-120667.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-120667.patch
new file mode 100644
index 000000000000..42530d8ec960
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-120667.patch
@@ -0,0 +1,239 @@
+From 353b19f03af1253e786a0eeeecd25b2f71434a90 Mon Sep 17 00:00:00 2001
+From: Nikola Pajkovsky <nikolap@openssl.org>
+Date: Fri, 6 Nov 2026 12:03:11 +0100
+Subject: [PATCH 2/2] asn1: reject cached encodings longer than INT_MAX
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The cached encoding length is stored as a long but reported through an
+int by ossl_asn1_enc_restore(). Lengths above INT_MAX can therefore
+produce a truncated allocation size during i2d encoding, followed by a
+memcpy using the original long length and overflowing the buffer.
+
+Reject oversized encodings when saving the cache and bypass any
+oversized cache encountered during restoration.
+
+Both checks are compiled out where LONG_MAX == INT_MAX, since no length
+above INT_MAX is representable there.
+
+Fixes CVE-2026-120667
+Signed-off-by: Nikola Pajkovsky <nikolap@openssl.org>
+Reviewed-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Bob Beck <beck@openssl.org>
+Reviewed-by: Saša Nedvědický <sashan@openssl.org>
+Merge-date: Mon Nov 30 08:43:51 2026
+
+(cherry picked from commit e70e09fbecc5c1dc2dd159cb63216bf06318e579)
+
+Resolved conflicts in test/x509_internal_test.c
+  The way to inspect error codes required special care.
+---
+ crypto/asn1/tasn_utl.c    |  12 ++++
+ test/x509_internal_test.c | 137 ++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 149 insertions(+)
+
+diff --git a/crypto/asn1/tasn_utl.c b/crypto/asn1/tasn_utl.c
+index 9fbe1f0b10..81f0a19712 100644
+--- a/crypto/asn1/tasn_utl.c
++++ b/crypto/asn1/tasn_utl.c
+@@ -7,6 +7,7 @@
+  * https://www.openssl.org/source/license.html
+  */
+ 
++#include <limits.h>
+ #include <stddef.h>
+ #include <string.h>
+ #include "internal/cryptlib.h"
+@@ -177,6 +178,12 @@ int ossl_asn1_enc_save(ASN1_VALUE **pval, const unsigned char *in, long inlen,
+ 
+     if (inlen <= 0)
+         return 0;
++#if LONG_MAX > INT_MAX
++    if (inlen > INT_MAX) {
++        ERR_raise(ERR_LIB_ASN1, ASN1_R_TOO_LONG);
++        return 0;
++    }
++#endif
+     if ((enc->enc = OPENSSL_malloc(inlen)) == NULL)
+         return 0;
+     memcpy(enc->enc, in, inlen);
+@@ -193,6 +200,11 @@ int ossl_asn1_enc_restore(int *len, unsigned char **out, const ASN1_VALUE **pval
+ 
+     if (enc == NULL || enc->modified)
+         return 0;
++    /* Decline a length the int out-parameter cannot represent */
++#if LONG_MAX > INT_MAX
++    if (enc->len > INT_MAX)
++        return 0;
++#endif
+     if (out) {
+         memcpy(*out, enc->enc, enc->len);
+         *out += enc->len;
+diff --git a/test/x509_internal_test.c b/test/x509_internal_test.c
+index 037e576f4a..6e959d90e6 100644
+--- a/test/x509_internal_test.c
++++ b/test/x509_internal_test.c
+@@ -9,11 +9,13 @@
+ 
+ /* Internal tests for the x509 and x509v3 modules */
+ 
++#include <limits.h>
+ #include <stdio.h>
+ #include <string.h>
+ 
+ #include <openssl/x509.h>
+ #include <openssl/x509v3.h>
++#include <openssl/err.h>
+ #include "testutil.h"
+ #include "internal/nelem.h"
+ #include "crypto/x509.h"
+@@ -276,11 +278,146 @@ static int tests_X509_PURPOSE(void)
+         && TEST_int_eq(X509_PURPOSE_get_id(xp), X509_PURPOSE_DEFAULT_ANY);
+ }
+ 
++#if LONG_MAX > INT_MAX
++static X509_CRL *crl_with_cached_enc(const char *cn)
++{
++    EVP_PKEY *pkey = NULL;
++    X509_NAME *name = NULL;
++    ASN1_TIME *tm = NULL;
++    X509_CRL *crl = NULL, *dec = NULL, *out = NULL;
++    unsigned char *der = NULL;
++    const unsigned char *p = NULL;
++    int derlen;
++
++    if (!TEST_ptr(pkey = EVP_PKEY_Q_keygen(NULL, NULL, "RSA", (size_t)2048))
++        || !TEST_ptr(name = X509_NAME_new())
++        || !TEST_true(X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
++            (const unsigned char *)cn, -1, -1, 0))
++        || !TEST_ptr(tm = ASN1_TIME_set(NULL, 0))
++        || !TEST_ptr(crl = X509_CRL_new())
++        || !TEST_true(X509_CRL_set_issuer_name(crl, name))
++        || !TEST_true(X509_CRL_set1_lastUpdate(crl, tm))
++        || !TEST_int_gt(X509_CRL_sign(crl, pkey, EVP_sha256()), 0)
++        || !TEST_int_gt(derlen = i2d_X509_CRL(crl, &der), 0))
++        goto err;
++
++    p = der;
++    if (!TEST_ptr(dec = d2i_X509_CRL(NULL, &p, derlen))
++        || !TEST_false(dec->crl.enc.modified)
++        || !TEST_ptr(dec->crl.enc.enc))
++        goto err;
++
++    out = dec;
++    dec = NULL;
++err:
++    X509_CRL_free(dec);
++    X509_CRL_free(crl);
++    OPENSSL_free(der);
++    ASN1_TIME_free(tm);
++    X509_NAME_free(name);
++    EVP_PKEY_free(pkey);
++
++    return out;
++}
++
++static int test_enc_restore_too_long(void)
++{
++    X509_CRL *crl = NULL;
++    unsigned char *der = NULL, *der_reenc = NULL;
++    long real_len = 0;
++    int ret = 0, len, len_reenc;
++
++    if (!TEST_ptr(crl = crl_with_cached_enc("enc restore too long")))
++        goto err;
++
++    /* Reference encoding, taken through the valid cache */
++    if (!TEST_int_gt(len = i2d_X509_CRL(crl, &der), 0))
++        goto err;
++
++    real_len = crl->crl.enc.len;
++    crl->crl.enc.len = 0x100000000L + real_len;
++
++    TEST_info("cached tbsCertList length: %ld, (int) of it: %d\n",
++        crl->crl.enc.len, (int)crl->crl.enc.len);
++
++    /*
++     * The unusable cache must be declined and the fields re-encoded,
++     * producing the same DER as the original cached encoding.
++     * Declining a cache is not an error and must leave the queue empty.
++     */
++    ERR_clear_error();
++    if (!TEST_int_gt(len_reenc = i2d_X509_CRL(crl, &der_reenc), 0)
++        || !TEST_mem_eq(der, (size_t)len, der_reenc, (size_t)len_reenc)
++        || !TEST_long_eq(ERR_peek_error(), 0L))
++        goto err;
++
++    ret = 1;
++err:
++    if (crl != NULL)
++        crl->crl.enc.len = real_len;
++    X509_CRL_free(crl);
++    OPENSSL_free(der);
++    OPENSSL_free(der_reenc);
++    return ret;
++}
++
++static int test_enc_save_too_long(void)
++{
++    int ret = 0;
++    X509_CRL *crl = NULL;
++    X509_CRL_INFO *info;
++    unsigned char buf[1] = { 0 };
++    unsigned char *der = NULL, *der_reenc = NULL;
++    int len, len_reenc;
++
++    if (!TEST_ptr(crl = crl_with_cached_enc("enc save too long")))
++        goto err;
++
++    /* Reference encoding taken through the valid cache */
++    if (!TEST_int_gt(len = i2d_X509_CRL(crl, &der), 0))
++        goto err;
++
++    info = &crl->crl;
++
++    ERR_clear_error();
++    if (!TEST_false(ossl_asn1_enc_save((ASN1_VALUE **)&info, buf,
++            (long)INT_MAX + 1, ASN1_ITEM_rptr(X509_CRL_INFO)))
++        || !TEST_ptr_null(crl->crl.enc.enc)
++        || !TEST_long_eq(crl->crl.enc.len, 0)
++        || !TEST_true(crl->crl.enc.modified))
++        goto err;
++    unsigned long e = ERR_peek_last_error();
++    if (!TEST_int_eq(ERR_GET_LIB(e), ERR_LIB_ASN1)
++        || !TEST_int_eq(ERR_GET_REASON(e), ASN1_R_TOO_LONG))
++        goto err;
++    ERR_clear_error();
++
++    /*
++     * The rejected save must leave the object re-encodable from its fields,
++     * producing the same DER as the original cached encoding.
++     */
++    if (!TEST_int_gt(len_reenc = i2d_X509_CRL(crl, &der_reenc), 0)
++        || !TEST_mem_eq(der, (size_t)len, der_reenc, (size_t)len_reenc))
++        goto err;
++
++    ret = 1;
++err:
++    X509_CRL_free(crl);
++    OPENSSL_free(der);
++    OPENSSL_free(der_reenc);
++    return ret;
++}
++#endif
++
+ int setup_tests(void)
+ {
+     ADD_TEST(test_standard_exts);
+     ADD_ALL_TESTS(test_a2i_ipaddress, OSSL_NELEM(a2i_ipaddress_tests));
+     ADD_TEST(test_enc_save_failure);
+     ADD_TEST(tests_X509_PURPOSE);
++#if LONG_MAX > INT_MAX
++    ADD_TEST(test_enc_restore_too_long);
++    ADD_TEST(test_enc_save_too_long);
++#endif
+     return 1;
+ }
+-- 
+2.56.0
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-121482.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-121482.patch
new file mode 100644
index 000000000000..38ff5196f3ec
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-121482.patch
@@ -0,0 +1,371 @@
+From 468c287cf451a834b370b69ab321b8ffdfac23aa Mon Sep 17 00:00:00 2001
+From: Neil Horman <nhorman@openssl.org>
+Date: Wed, 4 Nov 2026 18:02:16 -0500
+Subject: [PATCH] Reduce CPU usage for crl_crldp_check
+
+crl_crldp_check rebuilds the full X509_NAME for each crl distribution
+point in a certificate.  This operation needs to be preformed for each
+crl dp in a cert, time each crl being checked, leading to expoentital
+CPU time to execute a verification.  A malicious user can provide a
+certificate with a large number of CRL DPs, causing potential DoS on a
+system through extended execution time.
+
+Fix it by pre-building the CRLDP full names, before iterating over the
+loops, allowing for reuse of those names, rather than having to rebuild
+them each iteration
+
+Fixes: openssl/srt#560
+
+Fixes: CVE-2026-121482
+Reviewed-by: Mounir Idrassi <mounir.idrassi@idrix.fr>
+Reviewed-by: Bob Beck <beck@openssl.org>
+Merge-date: Wed Nov 18 20:33:16 2026
+Merged-from: https://github.com/openssl/openssl/pull/33546
+(cherry picked from commit 54e14955ef7cbea3b82adbc52b52aab8ac76387a)
+---
+ crypto/x509/x509_vfy.c | 196 +++++++++++++++++++++++++++++++++--------
+ 1 file changed, 161 insertions(+), 35 deletions(-)
+
+diff --git a/crypto/x509/x509_vfy.c b/crypto/x509/x509_vfy.c
+index c269b0af6bee5..9fe3e57e52a40 100644
+--- a/crypto/x509/x509_vfy.c
++++ b/crypto/x509/x509_vfy.c
+@@ -28,8 +28,13 @@
+ #include "crypto/x509.h"
+ #include "x509_local.h"
+ 
+-/* CRL score values */
++/*
++ * Defines the maximum number of relative dist points
++ * a certificate allows
++ */
++#define MAX_DP_NAMES 16
+ 
++/* CRL score values */
+ #define CRL_SCORE_NOCRITICAL 0x100 /* No unhandled critical extensions */
+ #define CRL_SCORE_SCOPE 0x080 /* certificate is within CRL scope */
+ #define CRL_SCORE_TIME 0x040 /* CRL times valid */
+@@ -64,22 +69,25 @@ static int check_sig_level(X509_STORE_CTX *ctx, X509 *cert);
+ static int check_curve(X509 *cert);
+ 
+ static int get_crl_score(X509_STORE_CTX *ctx, X509 **pissuer,
+-    unsigned int *preasons, X509_CRL *crl, X509 *x);
++    unsigned int *preasons, X509_CRL *crl, X509 *x, STACK_OF(X509_NAME) **crldp_names,
++    int *vfy_cb_err);
+ static int get_crl_delta(X509_STORE_CTX *ctx,
+-    X509_CRL **pcrl, X509_CRL **pdcrl, X509 *x);
++    X509_CRL **pcrl, X509_CRL **pdcrl, X509 *x, int *vfy_cb_err);
+ static void get_delta_sk(X509_STORE_CTX *ctx, X509_CRL **dcrl,
+     int *pcrl_score, X509_CRL *base,
+     STACK_OF(X509_CRL) *crls);
+ static void crl_akid_check(X509_STORE_CTX *ctx, X509_CRL *crl, X509 **pissuer,
+     int *pcrl_score);
+ static int crl_crldp_check(X509 *x, X509_CRL *crl, int crl_score,
+-    unsigned int *preasons);
++    unsigned int *preasons, STACK_OF(X509_NAME) **crldp_names,
++    int *vfy_cb_err);
+ static int check_crl_path(X509_STORE_CTX *ctx, X509 *x);
+ static int check_crl_chain(X509_STORE_CTX *ctx,
+     STACK_OF(X509) *cert_path,
+     STACK_OF(X509) *crl_path);
+ 
+ static int internal_verify(X509_STORE_CTX *ctx);
++static X509_NAME *crldp_full_name(const X509 *x, const DIST_POINT *dp);
+ 
+ static int null_callback(int ok, X509_STORE_CTX *e)
+ {
+@@ -1061,6 +1069,49 @@ static int check_revocation(X509_STORE_CTX *ctx)
+     return 1;
+ }
+ 
++/**
++ * @brief builds a stack of crldp full names from relative distribution points
++ * @param cert - The certificate to build full crldp names for
++ * @returns - a stack of X509_NAME structs, indexed in parallel with cert->crldp
++ * @returns NULL if an error occurred, such as trying to build more than MAX_DP_NAMES
++ * full names from relative distribution points
++ */
++static STACK_OF(X509_NAME) *get_crldp_full_names(const X509 *cert)
++{
++    int i;
++    STACK_OF(X509_NAME) *crldp_names = NULL;
++    DIST_POINT *dp;
++    X509_NAME *dp_name;
++    int full_names = 0;
++
++    crldp_names = sk_X509_NAME_new_reserve(NULL, sk_DIST_POINT_num(cert->crldp));
++    if (crldp_names == NULL)
++        return NULL;
++
++    for (i = 0; i < sk_DIST_POINT_num(cert->crldp); i++) {
++        dp = sk_DIST_POINT_value(cert->crldp, i);
++        if (dp->distpoint != NULL && dp->distpoint->type == 1) {
++            if (full_names >= MAX_DP_NAMES) {
++                ERR_raise_data(ERR_LIB_X509, X509_R_INVALID_DISTPOINT, "Too many relative dist points in certificate");
++                goto err;
++            }
++            full_names++;
++            dp_name = crldp_full_name(cert, dp);
++            if (dp_name == NULL)
++                goto err;
++        } else {
++            dp_name = NULL;
++        }
++
++        if (!sk_X509_NAME_push(crldp_names, dp_name))
++            goto err;
++    }
++    return crldp_names;
++err:
++    sk_X509_NAME_pop_free(crldp_names, X509_NAME_free);
++    return NULL;
++}
++
+ /* Sadly, returns 0 also on internal error. */
+ static int check_cert(X509_STORE_CTX *ctx)
+ {
+@@ -1068,6 +1119,8 @@ static int check_cert(X509_STORE_CTX *ctx)
+     int ok = 0;
+     int cnum = ctx->error_depth;
+     X509 *x = sk_X509_value(ctx->chain, cnum);
++    STACK_OF(X509_NAME) *crldp_names = NULL;
++    int vfy_cb_err = X509_V_OK;
+ 
+     ctx->current_cert = x;
+     ctx->current_issuer = NULL;
+@@ -1091,16 +1144,23 @@ static int check_cert(X509_STORE_CTX *ctx)
+             ok = ctx->get_crl(ctx, &crl, x);
+             if (crl != NULL) {
+                 ctx->current_crl_score = get_crl_score(ctx, &crl_issuer,
+-                    &reasons, crl, x);
++                    &reasons, crl, x, &crldp_names, &vfy_cb_err);
++                if (vfy_cb_err != X509_V_OK) {
++                    ok = verify_cb_crl(ctx, vfy_cb_err);
++                    goto done;
++                }
+                 ctx->current_issuer = crl_issuer;
+                 ctx->current_reasons = reasons;
+             }
+         } else {
+-            ok = get_crl_delta(ctx, &crl, &dcrl, x);
++            ok = get_crl_delta(ctx, &crl, &dcrl, x, &vfy_cb_err);
+         }
+         /* If error looking up CRL, nothing we can do except notify callback */
+         if (!ok) {
+-            ok = verify_cb_crl(ctx, X509_V_ERR_UNABLE_TO_GET_CRL);
++            if (vfy_cb_err == X509_V_OK)
++                vfy_cb_err = X509_V_ERR_UNABLE_TO_GET_CRL;
++
++            ok = verify_cb_crl(ctx, vfy_cb_err);
+             goto done;
+         }
+         ctx->current_crl = crl;
+@@ -1143,7 +1203,7 @@ static int check_cert(X509_STORE_CTX *ctx)
+ done:
+     X509_CRL_free(crl);
+     X509_CRL_free(dcrl);
+-
++    sk_X509_NAME_pop_free(crldp_names, X509_NAME_free);
+     ctx->current_crl = NULL;
+     return ok;
+ }
+@@ -1202,7 +1262,8 @@ static int check_crl_time(X509_STORE_CTX *ctx, X509_CRL *crl, int notify)
+ 
+ static int get_crl_sk(X509_STORE_CTX *ctx, X509_CRL **pcrl, X509_CRL **pdcrl,
+     X509 **pissuer, int *pscore, unsigned int *preasons,
+-    STACK_OF(X509_CRL) *crls)
++    STACK_OF(X509_CRL) *crls, STACK_OF(X509_NAME) **crldp_names,
++    int *vfy_cb_err)
+ {
+     int i, crl_score, best_score = *pscore;
+     unsigned int reasons, best_reasons = 0;
+@@ -1213,7 +1274,11 @@ static int get_crl_sk(X509_STORE_CTX *ctx, X509_CRL **pcrl, X509_CRL **pdcrl,
+     for (i = 0; i < sk_X509_CRL_num(crls); i++) {
+         crl = sk_X509_CRL_value(crls, i);
+         reasons = *preasons;
+-        crl_score = get_crl_score(ctx, &crl_issuer, &reasons, crl, x);
++
++        crl_score = get_crl_score(ctx, &crl_issuer, &reasons, crl, x, crldp_names, vfy_cb_err);
++        if (*vfy_cb_err != X509_V_OK)
++            return 0;
++
+         if (crl_score < best_score || crl_score == 0)
+             continue;
+         /* If current CRL is equivalent use it if it is newer */
+@@ -1349,15 +1414,64 @@ static void get_delta_sk(X509_STORE_CTX *ctx, X509_CRL **dcrl, int *pscore,
+     *dcrl = NULL;
+ }
+ 
+-/*
+- * For a given CRL return how suitable it is for the supplied certificate
+- * 'x'. The return value is a mask of several criteria. If the issuer is not
+- * the certificate issuer this is returned in *pissuer. The reasons mask is
+- * also used to determine if the CRL is suitable: if no new reasons the CRL
+- * is rejected, otherwise reasons is updated.
++/**
++ * @brief Score a candidate CRL for suitability in checking a certificate.
++ *
++ * Evaluates @p crl as a possible base CRL for determining the revocation
++ * status of @p x and returns a bitmask of CRL_SCORE_* flags describing how
++ * well it matches. A return of 0 means the CRL is unusable and must not be
++ * selected.
++ *
++ * The CRL is rejected outright (score 0) if any of the following hold:
++ *  - its issuingDistributionPoint extension is invalid (IDP_INVALID);
++ *  - it is a delta CRL (has a BaseCRLNumber). Deltas are considered
++ *    separately by get_delta_sk() once a base CRL has been chosen;
++ *  - it is indirect or carries onlySomeReasons, and
++ *    X509_V_FLAG_EXTENDED_CRL_SUPPORT is not set in @p ctx;
++ *  - it carries onlySomeReasons that add nothing to @p *preasons;
++ *  - its issuer name differs from the certificate's issuer and it is not
++ *    an indirect CRL;
++ *  - its issuing certificate cannot be located via the AKID check;
++ *  - its distribution point scope covers no reasons not already in
++ *    @p *preasons.
++ *
++ * Otherwise the following bits may be set in the result:
++ *  - CRL_SCORE_ISSUER_NAME: CRL issuer name equals the cert issuer name;
++ *  - CRL_SCORE_NOCRITICAL:  CRL has no unhandled critical extensions;
++ *  - CRL_SCORE_TIME:        CRL is within its validity period;
++ *  - CRL_SCORE_AKID (and related issuer bits): set by crl_akid_check();
++ *  - CRL_SCORE_SCOPE:       CRL distribution point scope matches @p x.
++ *
++ * Callers compare scores across candidates and keep the highest. A CRL
++ * scoring CRL_SCORE_VALID covers all criteria.
++ *
++ * @param[in]     ctx         Verification context. Supplies the
++ *                            verification flags and validation time.
++ * @param[out]    pissuer     On success, set to the certificate that issued
++ *                            @p crl, as located by crl_akid_check().
++ * @param[in,out] preasons    Reason codes already covered by previously
++ *                            selected CRLs. On a non-zero return, updated
++ *                            with the reasons this CRL newly covers.
++ * @param[in]     crl         Candidate CRL to score.
++ * @param[in]     x           Certificate whose revocation status is being
++ *                            checked.
++ * @param[in, out]    crldp_names Receives the CRL distribution point names
++ *                            matched for @p x, for use when checking
++ *                            indirect CRL entries.  It is passed in as a pointer
++ *                            to a pointer, so multiple calls to this function
++ *                            can reuse the constructed stack of crldp names for
++ *                            multiple CRL's without having to rebuild it multiple
++ *                            times.
++ * @param[out]    vfy_cb_err  Receives an X509_V_ERR_* code to report through
++ *                            the verify callback when scoring fails for a
++ *                            reportable reason.
++ *
++ * @return A bitmask of CRL_SCORE_* flags, or 0 if @p crl cannot be used.
++ *         @p *preasons is modified only on a non-zero return.
+  */
+ static int get_crl_score(X509_STORE_CTX *ctx, X509 **pissuer,
+-    unsigned int *preasons, X509_CRL *crl, X509 *x)
++    unsigned int *preasons, X509_CRL *crl, X509 *x, STACK_OF(X509_NAME) **crldp_names,
++    int *vfy_cb_err)
+ {
+     int crl_score = 0;
+     unsigned int tmp_reasons = *preasons, crl_reasons;
+@@ -1405,7 +1519,7 @@ static int get_crl_score(X509_STORE_CTX *ctx, X509 **pissuer,
+         return 0;
+ 
+     /* Check cert for matching CRL distribution points */
+-    if (crl_crldp_check(x, crl, crl_score, &crl_reasons)) {
++    if (crl_crldp_check(x, crl, crl_score, &crl_reasons, crldp_names, vfy_cb_err)) {
+         /* If no new reasons reject */
+         if ((crl_reasons & ~tmp_reasons) == 0)
+             return 0;
+@@ -1650,7 +1764,8 @@ static int crldp_check_crlissuer(DIST_POINT *dp, X509_CRL *crl, int crl_score)
+ 
+ /* Check CRLDP and IDP */
+ static int crl_crldp_check(X509 *x, X509_CRL *crl, int crl_score,
+-    unsigned int *preasons)
++    unsigned int *preasons, STACK_OF(X509_NAME) **crldp_names,
++    int *vfy_cb_err)
+ {
+     int i;
+ 
+@@ -1666,7 +1781,7 @@ static int crl_crldp_check(X509 *x, X509_CRL *crl, int crl_score,
+     *preasons = crl->idp_reasons;
+     for (i = 0; i < sk_DIST_POINT_num(x->crldp); i++) {
+         DIST_POINT *dp = sk_DIST_POINT_value(x->crldp, i);
+-        X509_NAME *dpname = NULL;
++        X509_NAME *dpname;
+         int match;
+ 
+         if (!crldp_check_crlissuer(dp, crl, crl_score))
+@@ -1674,16 +1789,18 @@ static int crl_crldp_check(X509 *x, X509_CRL *crl, int crl_score,
+         if (crl->idp == NULL) {
+             match = 1;
+         } else {
+-            /*
+-             * A relative distribution point name is only comparable in
+-             * full form.  Build it for this one comparison and discard it;
+-             * if that fails the entry simply does not match.
+-             */
+-            if (dp->distpoint != NULL && dp->distpoint->type == 1
+-                && (dpname = crldp_full_name(x, dp)) == NULL)
+-                continue;
++            if (dp->distpoint != NULL && dp->distpoint->type == 1) {
++                if (*crldp_names == NULL) {
++                    *crldp_names = get_crldp_full_names(x);
++                    if (*crldp_names == NULL) {
++                        *vfy_cb_err = X509_V_ERR_UNSPECIFIED;
++                        return 0;
++                    }
++                }
++            }
++
++            dpname = sk_X509_NAME_value(*crldp_names, i);
+             match = idp_check_dp(dp->distpoint, dpname, crl->idp->distpoint);
+-            X509_NAME_free(dpname);
+         }
+         if (match) {
+             *preasons &= dp->dp_reasons;
+@@ -1699,21 +1816,25 @@ static int crl_crldp_check(X509 *x, X509_CRL *crl, int crl_score,
+  * to find a delta CRL too
+  */
+ static int get_crl_delta(X509_STORE_CTX *ctx,
+-    X509_CRL **pcrl, X509_CRL **pdcrl, X509 *x)
++    X509_CRL **pcrl, X509_CRL **pdcrl, X509 *x,
++    int *vfy_cb_err)
+ {
+     int ok;
+     X509 *issuer = NULL;
+     int crl_score = 0;
+     unsigned int reasons;
+     X509_CRL *crl = NULL, *dcrl = NULL;
+-    STACK_OF(X509_CRL) *skcrl;
++    STACK_OF(X509_CRL) *skcrl = NULL;
+     const X509_NAME *nm = X509_get_issuer_name(x);
++    STACK_OF(X509_NAME) *crldp_names = NULL;
+ 
+     reasons = ctx->current_reasons;
+     ok = get_crl_sk(ctx, &crl, &dcrl,
+-        &issuer, &crl_score, &reasons, ctx->crls);
++        &issuer, &crl_score, &reasons, ctx->crls, &crldp_names, vfy_cb_err);
+     if (ok)
+         goto done;
++    if (*vfy_cb_err != X509_V_OK)
++        goto done;
+ 
+     /* Lookup CRLs from store */
+     skcrl = ctx->lookup_crls(ctx, nm);
+@@ -1722,11 +1843,16 @@ static int get_crl_delta(X509_STORE_CTX *ctx,
+     if (skcrl == NULL && crl != NULL)
+         goto done;
+ 
+-    get_crl_sk(ctx, &crl, &dcrl, &issuer, &crl_score, &reasons, skcrl);
+-
+-    sk_X509_CRL_pop_free(skcrl, X509_CRL_free);
++    ok = get_crl_sk(ctx, &crl, &dcrl, &issuer, &crl_score, &reasons, skcrl, &crldp_names, vfy_cb_err);
+ 
+ done:
++    sk_X509_CRL_pop_free(skcrl, X509_CRL_free);
++    sk_X509_NAME_pop_free(crldp_names, X509_NAME_free);
++    if (*vfy_cb_err != X509_V_OK) {
++        X509_CRL_free(crl);
++        X509_CRL_free(dcrl);
++        crl = dcrl = NULL;
++    }
+     /* If we got any kind of CRL use it and return success */
+     if (crl != NULL) {
+         ctx->current_issuer = issuer;
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-124709.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-124709.patch
new file mode 100644
index 000000000000..503feb5a122d
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-124709.patch
@@ -0,0 +1,78 @@
+From f3acb0a3328046741479482c51cec815839e1b05 Mon Sep 17 00:00:00 2001
+From: 007bsd <007bsd@proton.me>
+Date: Fri, 13 Nov 2026 13:15:40 +0200
+Subject: [PATCH] QUIC: garbage collect deleted streams whose receive part is
+ terminal
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+A deleted stream with a receive part was only garbage collected once
+its STOP_SENDING frame had been acknowledged: qsm_ready_for_gc() had
+recv_stream_fully_drained hard-coded to 0.  STOP_SENDING is not sent
+for a receive part that is already in a terminal state (all data
+received, or RESET_STREAM received), so such a stream stayed in the
+stream map for the life of the connection.
+
+A stream rejected by the incoming stream policy returns its stream
+credit when it is rejected.  A peer can open a stream with a
+RESET_STREAM frame: the stream is created, rejected and reset by the
+same frame, which cancels STOP_SENDING.  The stream is never collected
+while its credit has been returned, so the peer can repeat this
+without limit and grow the server's memory.
+
+Treat the terminal receive states (DATA_RECVD, DATA_READ, RESET_RECVD
+and RESET_READ) as fully drained.  Frames arriving later for a
+collected peer-initiated stream are ignored by
+depack_do_implicit_stream_create(), as for streams collected after
+STOP_SENDING was acknowledged.
+
+Fixes: CVE-2026-124709
+Fixes: 4f5b40c8fb1 "quic: collect rejected incoming streams and return their stream credit"
+
+Assisted-by: Claude:claude-opus-5-5
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Reviewed-by: Saša Nedvědický <sashan@openssl.org>
+Merge-date: Mon Nov 16 13:10:34 2026
+Merged-from: https://github.com/openssl/openssl/pull/33718
+(cherry picked from commit b4ed1a8163d11f997b5ec9dce7639da3979d31a2)
+---
+ ssl/quic/quic_stream_map.c | 23 ++++++++++++++++++++++-
+ 1 file changed, 22 insertions(+), 1 deletion(-)
+
+diff --git a/ssl/quic/quic_stream_map.c b/ssl/quic/quic_stream_map.c
+index 761b577d261c2..c02b2d25d17c4 100644
+--- a/ssl/quic/quic_stream_map.c
++++ b/ssl/quic/quic_stream_map.c
+@@ -292,9 +292,30 @@ static ossl_unused int qsm_send_part_permits_gc(const QUIC_STREAM *qs)
+     }
+ }
+ 
++static int qsm_recv_part_is_terminal(const QUIC_STREAM *qs)
++{
++    switch (qs->recv_state) {
++    case QUIC_RSTREAM_STATE_DATA_RECVD:
++    case QUIC_RSTREAM_STATE_DATA_READ:
++    case QUIC_RSTREAM_STATE_RESET_RECVD:
++    case QUIC_RSTREAM_STATE_RESET_READ:
++        return 1;
++    default:
++        return 0;
++    }
++}
++
+ static int qsm_ready_for_gc(QUIC_STREAM_MAP *qsm, QUIC_STREAM *qs)
+ {
+-    int recv_stream_fully_drained = 0; /* TODO(QUIC FUTURE): Optimisation */
++    /*
++     * Once the receive part has reached a terminal state (all data received
++     * or the peer reset the stream) there is nothing more the peer can send
++     * which we need to track, so we do not need to wait for STOP_SENDING to
++     * be acknowledged. Note that STOP_SENDING may never be sent at all in
++     * this case (e.g. if the peer's RESET_STREAM arrives first), so waiting
++     * for it would leak the stream for the lifetime of the connection.
++     */
++    int recv_stream_fully_drained = qsm_recv_part_is_terminal(qs);
+ 
+     /*
+      * If sstream has no FIN, we auto-reset it at marked-for-deletion time, so
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-35190.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-35190.patch
new file mode 100644
index 000000000000..5b32287864bd
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-35190.patch
@@ -0,0 +1,114 @@
+From 9491b0d9cc7950af1f3dc89499bd5433b9cd4f43 Mon Sep 17 00:00:00 2001
+From: Daniel Kubec <kubec@openssl.foundation>
+Date: Tue, 10 Nov 2026 14:28:58 +0100
+Subject: [PATCH] Fix out-of-bounds read of suiteb_curves[] in TLS 1.3
+ key_share selection
+
+In Suite B mode tls1_get_supported_groups() replaces the configured
+supported-groups list with the fixed two-element suiteb_curves[] array, but
+tls1_get_group_tuples() kept returning the tuples derived from the configured
+group list. The two functions therefore disagreed: the group-selection walk in
+tls_parse_ctos_key_share() advanced first_group_in_tuple through the short
+suiteb_curves[] array using tuple sizes that summed to the much longer
+configured list, so check_overlap()/check_in_list() read past the end of
+suiteb_curves[].
+
+Fixes: CVE-2026-35190
+Assisted-by: Claude:claude-fable-5-2
+Reviewed-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Merge-date: Mon Nov 16 12:29:59 2026
+Merged-from: https://github.com/openssl/openssl/pull/33721
+---
+ ssl/statem/extensions_srvr.c | 14 ++++++++++++++
+ ssl/t1_lib.c                 | 29 +++++++++++++++++++++++++++++
+ 2 files changed, 43 insertions(+)
+
+diff --git a/ssl/statem/extensions_srvr.c b/ssl/statem/extensions_srvr.c
+index 5218547f591f9..80a1a9a3cd2ba 100644
+--- a/ssl/statem/extensions_srvr.c
++++ b/ssl/statem/extensions_srvr.c
+@@ -830,6 +830,7 @@ int tls_parse_ctos_key_share(SSL_CONNECTION *s, PACKET *pkt,
+     const size_t *srvrtuples;
+     uint16_t *first_group_in_tuple;
+     size_t clnt_num_groups, srvr_num_groups, srvr_num_tuples;
++    size_t srvr_groups_remaining;
+     PACKET *encoded_pubkey_arr = NULL;
+     uint16_t *keyshares_arr = NULL;
+     size_t keyshares_cnt = 0;
+@@ -913,10 +914,23 @@ int tls_parse_ctos_key_share(SSL_CONNECTION *s, PACKET *pkt,
+      * Remark: Selection priority different for client- or server-preference
+      */
+     first_group_in_tuple = (uint16_t *)srvrgroups;
++    srvr_groups_remaining = srvr_num_groups;
+     for (current_tuple = 0; current_tuple < srvr_num_tuples; current_tuple++) {
+         size_t number_of_groups_in_tuple = srvrtuples[current_tuple];
+         int prio_group_idx = 0, candidate_group_idx = 0;
+ 
++        /*
++         * The tuple sizes must partition srvrgroups exactly. A tuple larger
++         * than the groups still left means the group and tuple lists have
++         * come from different sources, which is an internal error: stop here
++         * rather than reading past the end of srvrgroups.
++         */
++        if (number_of_groups_in_tuple > srvr_groups_remaining) {
++            SSLfatal(s, SSL_AD_INTERNAL_ERROR, ERR_R_INTERNAL_ERROR);
++            goto err;
++        }
++        srvr_groups_remaining -= number_of_groups_in_tuple;
++
+         /* Server or client preference ? */
+         if (s->options & SSL_OP_CIPHER_SERVER_PREFERENCE) {
+             /* Server preference */
+diff --git a/ssl/t1_lib.c b/ssl/t1_lib.c
+index 2b77c82fac31f..0f3126ae9a2e8 100644
+--- a/ssl/t1_lib.c
++++ b/ssl/t1_lib.c
+@@ -209,6 +209,14 @@ static const uint16_t suiteb_curves[] = {
+     OSSL_TLS_GROUP_ID_secp384r1,
+ };
+ 
++/*
++ * Group tuples matching the Suite B group lists returned by
++ * tls1_get_supported_groups(): a single tuple holding both P-256 and P-384,
++ * or a single tuple holding just one of them.
++ */
++static const size_t suiteb_tuples_both[] = { OSSL_NELEM(suiteb_curves) };
++static const size_t suiteb_tuples_one[] = { 1 };
++
+ /* Group list string of the built-in pseudo group DEFAULT_SUITE_B */
+ #define SUITE_B_GROUP_NAME "DEFAULT_SUITE_B"
+ #define SUITE_B_GROUP_LIST "?secp256r1:?secp384r1",
+@@ -838,11 +846,32 @@ void tls1_get_requested_keyshare_groups(SSL_CONNECTION *s, const uint16_t **pgro
+     }
+ }
+ 
++/*
++ * Set *ptuples to the list of group tuple sizes and *ptupleslen to the number
++ * of tuples. The tuples returned here always partition exactly the group list
++ * returned by tls1_get_supported_groups().
++ */
+ void tls1_get_group_tuples(SSL_CONNECTION *s, const size_t **ptuples,
+     size_t *ptupleslen)
+ {
+     SSL_CTX *sctx = SSL_CONNECTION_GET_CTX(s);
+ 
++    if (tls1_suiteb(s)) {
++        const uint16_t *groups;
++        size_t groupslen;
++
++        /*
++         * In Suite B mode the fixed group list forms a single tuple. Derive
++         * its size from the list tls1_get_supported_groups() actually returns
++         * rather than repeating the Suite B profile selection here.
++         */
++        tls1_get_supported_groups(s, &groups, &groupslen);
++        *ptuples = groupslen == OSSL_NELEM(suiteb_curves) ? suiteb_tuples_both
++                                                          : suiteb_tuples_one;
++        *ptupleslen = 1;
++        return;
++    }
++
+     if (s->ext.supportedgroups == NULL) {
+         *ptuples = sctx->ext.tuples;
+         *ptupleslen = sctx->ext.tuples_len;
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-84785.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-84785.patch
new file mode 100644
index 000000000000..11e8a6cd8c8c
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-84785.patch
@@ -0,0 +1,212 @@
+From 7a14b6e410c881365881596231ea6f88e7d27c6e Mon Sep 17 00:00:00 2001
+From: Duc Anh Luu <luuducanh05051995@gmail.com>
+Date: Fri, 23 Oct 2026 08:54:24 +0700
+Subject: [PATCH] QUIC: limit the number of out-of-order ranges per stream
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Receive flow control bounds the highest offset a peer may send on a
+stream, but not the number of disjoint ranges the reassembly buffer
+keeps. A peer that sends 1-byte STREAM frames at offsets 1, 3, 5, ...
+and never sends offset 0 makes the receiver keep one range and one
+chunk per frame, about 150 bytes each, for data the application can
+never read. The window does not move because nothing is read, so a
+single stream can hold tens of megabytes within the default 512 KiB
+window.
+
+Limit the number of ranges buffered per stream to 1024 and close the
+connection with FLOW_CONTROL_ERROR when a frame would create more. A
+sender that retransmits lost data stays far below this.
+
+test_rstream_reorder shuffled 4096 1-byte frames at random, which
+leaves about 1024 gaps open at once. Use 2048 bytes so it stays well
+below the limit while still covering every frame size.
+
+Fixes CVE-2026-84785
+
+Reviewed-by: Saša Nedvědický <sashan@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Mon Nov 23 17:25:02 2026
+Merged-from: https://github.com/openssl/openssl/pull/33346
+(cherry picked from commit 5bd2aed595045760ecb4605e27f5eb5e092e0258)
+---
+ include/internal/quic_strm_reas.h |  9 ++++
+ ssl/quic/quic_strm_reas.c         | 18 ++++++++
+ test/quic_stream_test.c           | 72 ++++++++++++++++++++++++++++++-
+ 3 files changed, 98 insertions(+), 1 deletion(-)
+
+diff --git a/include/internal/quic_strm_reas.h b/include/internal/quic_strm_reas.h
+index c55a77600415a..30d37035125ae 100644
+--- a/include/internal/quic_strm_reas.h
++++ b/include/internal/quic_strm_reas.h
+@@ -17,6 +17,15 @@
+ #ifndef OPENSSL_NO_QUIC
+ #include "internal/ossl_rbtree.h"
+ 
++/*
++ * Maximum number of disjoint ranges buffered per stream. Flow control
++ * bounds only the highest offset a peer may send, so without this
++ * limit tiny fragments separated by gaps could make the receiver keep
++ * one range per fragment. A legitimate sender retransmits lost data
++ * and stays well below this limit.
++ */
++#define QUIC_SFRAME_SET_MAX_RANGES 1024
++
+ typedef struct sframe_set_t {
+     OSSL_RBT_HEAD(srange, sframe_set_t)
+     ranges;
+diff --git a/ssl/quic/quic_strm_reas.c b/ssl/quic/quic_strm_reas.c
+index 7d73fa00281a8..fe393dc37564b 100644
+--- a/ssl/quic/quic_strm_reas.c
++++ b/ssl/quic/quic_strm_reas.c
+@@ -63,6 +63,7 @@ struct stream_chunk_t {
+ struct quic_rstream_qparm_st {
+     size_t rsqp_pkt_overhead_treshold;
+     size_t rsqp_pkt_overhead_sz;
++    size_t rsqp_range_limit;
+     QUIC_CHANNEL *rsqp_ch;
+ };
+ 
+@@ -225,6 +226,19 @@ static int keep_schunk_data_on_packet(SFRAME_SET *fs, OSSL_QRX_PKT *pkt,
+     return 1;
+ }
+ 
++static int is_range_limit_exceeded(SFRAME_SET *fs)
++{
++    if (fs->stream_ranges >= fs->rsqp->rsqp_range_limit) {
++        ossl_quic_channel_raise_protocol_error(fs->rsqp->rsqp_ch,
++            OSSL_QUIC_ERR_FLOW_CONTROL_ERROR,
++            OSSL_QUIC_FRAME_TYPE_STREAM,
++            "too many gaps in stream data");
++        return 1;
++    }
++
++    return 0;
++}
++
+ static struct stream_chunk_t *new_schunk(SFRAME_SET *fs, OSSL_QRX_PKT *pkt,
+     UINT_RANGE *r, const unsigned char *data)
+ {
+@@ -973,6 +987,9 @@ int ossl_sframe_set_insert(SFRAME_SET *fs, UINT_RANGE *r, OSSL_QRX_PKT *pkt,
+     assert(r->start < r->end);
+ 
+     if ((sr = find_range(fs, &key_sr)) == NULL) {
++        if (is_range_limit_exceeded(fs))
++            return 0;
++
+         sc = new_schunk(fs, pkt, r, data);
+         if (sc == NULL)
+             goto err;
+@@ -1373,6 +1390,7 @@ QUIC_RSTREAM_QPARM *ossl_quic_rstream_qparm_new(QUIC_CHANNEL *ch)
+         rsqp->rsqp_pkt_overhead_treshold = PKT_BUFFER_OVERHEAD_TRESHOLD;
+         rsqp->rsqp_pkt_overhead_sz = 0;
+         rsqp->rsqp_ch = ch;
++        rsqp->rsqp_range_limit = QUIC_SFRAME_SET_MAX_RANGES;
+     }
+ 
+     return rsqp;
+diff --git a/test/quic_stream_test.c b/test/quic_stream_test.c
+index 307265c8aa544..b0da9dc47d896 100644
+--- a/test/quic_stream_test.c
++++ b/test/quic_stream_test.c
+@@ -11,6 +11,7 @@
+ #include "internal/packet.h"
+ #include "internal/quic_record_rx.h"
+ #include "internal/quic_stream.h"
++#include "internal/quic_strm_reas.h"
+ #include "../ssl/quic/quic_record_rx_local.h"
+ #include "../ssl/quic/quic_channel_local.h"
+ #include "internal/nelem.h"
+@@ -975,7 +976,7 @@ static int test_rstream_reorder(int idx)
+     QUIC_CHANNEL *ch = NULL;
+     OSSL_QRX_PKT **pkts = NULL;
+     QUIC_RSTREAM_QPARM *rsqp = NULL;
+-    const size_t data_size = 4096;
++    const size_t data_size = 2048;
+     const size_t framesz = 1 + (size_t)(idx % 17);
+     const int cleanse = (idx & 1);
+     const size_t nframes = (data_size + framesz - 1) / framesz;
+@@ -1327,6 +1328,74 @@ static int test_rstream_fin_final_size(void)
+     return ret;
+ }
+ 
++/*
++ * A peer must not be able to make the receiver keep an unbounded number
++ * of disjoint ranges by sending tiny fragments with gaps between them.
++ * Flow control only bounds the highest offset, not the number of ranges.
++ */
++static int test_rstream_range_limit(void)
++{
++    QUIC_RSTREAM *rstream = NULL;
++    QUIC_CHANNEL *ch = NULL;
++    QUIC_RSTREAM_QPARM *rsqp = NULL;
++    OSSL_QRX_PKT *pkt = NULL;
++    unsigned char pdata[2] = { 0x41, 0x42 };
++    uint64_t off;
++    size_t i;
++    int ret = 0;
++
++    if (!TEST_ptr(pkt = pkt_test_new(1200))
++        || !TEST_ptr(ch = OPENSSL_zalloc(sizeof(QUIC_CHANNEL)))
++        || !TEST_ptr(rsqp = ossl_quic_rstream_qparm_new(ch))
++        || !TEST_ptr(rstream = ossl_quic_rstream_new(NULL, NULL, rsqp)))
++        goto err;
++
++    /* 1-byte fragments at offsets 1, 3, 5, ... each create a new range */
++    for (i = 0; i < QUIC_SFRAME_SET_MAX_RANGES; i++) {
++        off = 1 + 2 * i;
++        if (!TEST_true(ossl_quic_rstream_queue_data(rstream, pkt, off,
++                pdata, 1, 0)))
++            goto err;
++    }
++
++    if (!TEST_size_t_eq(ossl_quic_rstream_get_range_count(rstream),
++            QUIC_SFRAME_SET_MAX_RANGES)
++        || !TEST_int_eq(ch->protocol_error, 0))
++        goto err;
++
++    /* extending an existing range does not create a new one */
++    if (!TEST_true(ossl_quic_rstream_queue_data(rstream, pkt, 2,
++            pdata, 1, 0))
++        || !TEST_size_t_eq(ossl_quic_rstream_get_range_count(rstream),
++            QUIC_SFRAME_SET_MAX_RANGES - 1))
++        goto err;
++
++    /* two more disjoint fragments: the first fits, the second exceeds */
++    off = 1 + 2 * QUIC_SFRAME_SET_MAX_RANGES;
++    if (!TEST_true(ossl_quic_rstream_queue_data(rstream, pkt, off,
++            pdata, 1, 0))
++        || !TEST_int_eq(ch->protocol_error, 0))
++        goto err;
++
++    if (!TEST_false(ossl_quic_rstream_queue_data(rstream, pkt, off + 2,
++            pdata, 1, 0))
++        || !TEST_int_eq(ch->protocol_error, 1)
++        || !TEST_uint64_t_eq(ch->terminate_cause.error_code,
++            OSSL_QUIC_ERR_FLOW_CONTROL_ERROR)
++        || !TEST_size_t_eq(ossl_quic_rstream_get_range_count(rstream),
++            QUIC_SFRAME_SET_MAX_RANGES))
++        goto err;
++
++    ret = 1;
++
++err:
++    ossl_quic_rstream_free(rstream);
++    ossl_quic_rstream_qparm_destroy(rsqp);
++    pkt_test_free(pkt);
++    ossl_quic_channel_free(ch);
++    return ret;
++}
++
+ static int cleanse_buf_check(const unsigned char *buf, size_t size,
+     size_t data_start, size_t data_end)
+ {
+@@ -2947,6 +3016,7 @@ int setup_tests(void)
+     ADD_TEST(test_rstream_dstorage_two_sided_overlap);
+     ADD_TEST(test_rstream_zero_length_read);
+     ADD_TEST(test_rstream_fin_final_size);
++    ADD_TEST(test_rstream_range_limit);
+     ADD_TEST(test_rstream_cleanse_dropped_bytes);
+     ADD_TEST(test_rstream_chunk_partial_overlap);
+     ADD_TEST(test_rstream_chunk_full_overlap);
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-84786.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-84786.patch
new file mode 100644
index 000000000000..8be888ba4129
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-84786.patch
@@ -0,0 +1,168 @@
+From 1ad851363d5b8588b0d40edcc045fd633e93f0c2 Mon Sep 17 00:00:00 2001
+From: Viktor Dukhovni <viktor@openssl.org>
+Date: Tue, 27 Oct 2026 15:26:04 +1100
+Subject: [PATCH] Avoid unlikely DANE "2 1 0" check NPE.
+
+A null pointer exception may happen in a DANE-enabled TLS client when the
+loaded TLSA RRset includes both:
+
+* A TLSA RR with usage PKIX-TA(0) or PKIX-EE(1).
+* A DANE-TA(2) SPKI(1) Full(0) record specifying a TA public key in full.
+
+and the server's EE certificate is self-signed and present in the validator's
+trust store (the server claims a trust anchor cert as its own certficate).
+
+This requires that the client application actually supports both the PKIX-??
+and DANE-?? TLSA usages.
+
+Fixes CVE-2026-84786
+
+Reviewed-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Reviewed-by: Bob Beck <beck@openssl.org>
+Merge-date: Tue Nov 24 08:05:33 2026
+Merged-from: https://github.com/openssl/openssl/pull/33634
+---
+ crypto/x509/x509_vfy.c | 23 ++++++++++----
+ test/danetest.c        | 72 ++++++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 89 insertions(+), 6 deletions(-)
+
+diff --git a/crypto/x509/x509_vfy.c b/crypto/x509/x509_vfy.c
+index 9fe3e57e52a40..6d1e10886b7ce 100644
+--- a/crypto/x509/x509_vfy.c
++++ b/crypto/x509/x509_vfy.c
+@@ -3248,14 +3248,26 @@ static int check_dane_issuer(X509_STORE_CTX *ctx, int depth)
+     return X509_TRUST_UNTRUSTED;
+ }
+ 
++/*
++ * As a last resort, check whether the last untrusted certificate is signed by
++ * an explicit DANE-TA(2) SPKI(1) Full(0) public key in the TLSA RRset.
++ */
+ static int check_dane_pkeys(X509_STORE_CTX *ctx)
+ {
+     SSL_DANE *dane = ctx->dane;
+     danetls_record *t;
+-    int num = ctx->num_untrusted;
+-    X509 *cert = sk_X509_value(ctx->chain, num - 1);
++    X509 *cert;
+     int recnum = sk_danetls_record_num(dane->trecs);
+-    int i;
++    int ix, i;
++
++    /*
++     * When a self-signed leaf was replaced by its trust store copy,
++     * num_untrusted is 0 and the leaf itself is checked against the keys.
++     */
++    ix = ctx->num_untrusted > 0 ? ctx->num_untrusted - 1 : 0;
++    cert = sk_X509_value(ctx->chain, ix);
++    if (!ossl_assert(cert != NULL))
++        return X509_TRUST_UNTRUSTED;
+ 
+     for (i = 0; i < recnum; ++i) {
+         t = sk_danetls_record_value(dane->trecs, i);
+@@ -3268,12 +3280,11 @@ static int check_dane_pkeys(X509_STORE_CTX *ctx)
+ 
+         /* Record match via a bare TA public key */
+         ctx->bare_ta_signed = 1;
+-        dane->mdpth = num - 1;
++        dane->mdpth = ix;
+         dane->mtlsa = t;
+ 
+         /* Prune any excess chain certificates */
+-        num = sk_X509_num(ctx->chain);
+-        for (; num > ctx->num_untrusted; --num)
++        for (i = sk_X509_num(ctx->chain) - 1; i > ix; --i)
+             X509_free(sk_X509_pop(ctx->chain));
+ 
+         return X509_TRUST_TRUSTED;
+diff --git a/test/danetest.c b/test/danetest.c
+index f849e3f7f39f1..cdb268647b79b 100644
+--- a/test/danetest.c
++++ b/test/danetest.c
+@@ -405,6 +405,75 @@ static int run_tlsatest(void)
+     return ret;
+ }
+ 
++#ifndef OPENSSL_NO_ECX
++/*
++ * DER-encoding of a throw-away ED25519 public key, that will not match
++ * the CA key
++ */
++static const unsigned char edkey[] = {
++    0x30, 0x2a, 0x30, 0x05, 0x06, 0x03, 0x2b, 0x65, 0x70, 0x03, 0x21, 0x00,
++    0x94, 0xd9, 0xa3, 0xe4, 0xbb, 0x53, 0x2c, 0x5c, 0x34, 0x63, 0xc1, 0xb3,
++    0x69, 0xae, 0x1c, 0xc9, 0x3f, 0xd7, 0xf7, 0xe7, 0x1c, 0x2f, 0xfa, 0x34,
++    0x18, 0x24, 0x20, 0x18, 0x94, 0xcd, 0x29, 0x10
++};
++
++static int run_trusted_ee_test(void)
++{
++    SSL_CTX *ctx = NULL;
++    SSL *ssl = NULL;
++    X509 *cacert = NULL;
++    EVP_PKEY *capkey = NULL;
++    unsigned char *cakbuf = NULL, *cp;
++    STACK_OF(X509) *chain = NULL;
++    int caklen;
++    int ret = 0;
++
++    /* Create a DANE-enabled SSL handle, with CAfile as trust store. */
++    if (!TEST_ptr(ctx = SSL_CTX_new(TLS_client_method()))
++        || !TEST_int_gt(SSL_CTX_dane_enable(ctx), 0)
++        || !TEST_true(SSL_CTX_load_verify_file(ctx, CAfile))
++        || !TEST_int_gt(SSL_CTX_dane_mtype_set(ctx, EVP_sha512(), 2, 1), 0)
++        || !TEST_int_gt(SSL_CTX_dane_mtype_set(ctx, EVP_sha256(), 1, 2), 0)
++        || !TEST_ptr(ssl = SSL_new(ctx))
++        || !TEST_int_gt(SSL_dane_enable(ssl, NULL), 0))
++        goto end;
++    SSL_set_connect_state(ssl);
++
++    if (!TEST_ptr(cacert = load_cert_pem(CAfile, NULL))
++        || !TEST_ptr(capkey = X509_get0_pubkey(cacert))
++        || !TEST_int_gt((caklen = i2d_PUBKEY(capkey, NULL)), 0)
++        || !TEST_ptr(cp = cakbuf = OPENSSL_malloc(caklen))
++        || !TEST_int_eq(i2d_PUBKEY(capkey, &cp), caklen)
++        || !TEST_ptr(chain = sk_X509_new_reserve(NULL, 1))
++        || !TEST_int_gt(sk_X509_push(chain, cacert), 0))
++        goto end;
++
++    /*
++     * Register a matching DANE-TA(2) SPKI(1) Full(0) TLSA RR,
++     * and a non-matching PKIX-EE(1) RR to enable trust store matching,
++     * and in the end fall back to DANE-TA(2).
++     */
++    if (!TEST_int_gt(SSL_dane_tlsa_add(ssl, 2, 1, 0, cakbuf, caklen), 0)
++        || !TEST_int_gt(SSL_dane_tlsa_add(ssl, 1, 1, 0, edkey, sizeof(edkey)), 0))
++        goto end;
++
++    /* Now "verify" the certificate, this should succeed. */
++    if (!TEST_int_gt(verify_chain(ssl, chain), 0)
++        || !TEST_long_eq(SSL_get_verify_result(ssl), X509_V_OK))
++        goto end;
++    ret = 1;
++
++end:
++    OPENSSL_free(cakbuf);
++    SSL_free(ssl);
++    SSL_CTX_free(ctx);
++    sk_X509_free(chain);
++    X509_free(cacert);
++
++    return ret;
++}
++#endif /* OPENSSL_NO_ECX */
++
+ OPT_TEST_DECLARE_USAGE("basedomain CAfile tlsafile\n")
+ 
+ int setup_tests(void)
+@@ -420,6 +489,9 @@ int setup_tests(void)
+         return 0;
+ 
+     ADD_TEST(run_tlsatest);
++#ifndef OPENSSL_NO_ECX
++    ADD_TEST(run_trusted_ee_test);
++#endif
+     return 1;
+ }
+ 
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-88822.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-88822.patch
new file mode 100644
index 000000000000..0599280be7f1
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-88822.patch
@@ -0,0 +1,49 @@
+From 1a73dc590cbad62d6f0329ea4779eadaa8d8fd75 Mon Sep 17 00:00:00 2001
+From: Neil Horman <nhorman@openssl.org>
+Date: Thu, 5 Nov 2026 15:28:03 -0500
+Subject: [PATCH] crypto/bio/bss_dgram.c: initialise variable in
+ BIO_CTRL_DGRAM_DETECT_PEER_ADDR
+
+BIO_dgram_detect_peer_addr() (that is, among other things, used
+in the QUIC stack to automatically detect peer addresses
+for independently connected sockets in QUIC connections) used
+struct sockaddr field to size the buffer for the getpername() call,
+whose size (16 bytes) was enough for IPv4 addresses, but too small
+for other address families, including IPv6 (struct sockaddr_in6
+is 28 bytes in size);  getpeername() call updated only the supplied
+part of the buffer, and the returned result size was capped using
+address-family-aware BIO_ADDR_sockaddr_size(), that led to returning
+the uninitialised stack data beyond the part updated by getpeername().
+
+Update the command to ensure that the BIO_ADDR variable used for this
+operation is initialized to zero, and pass the full size of the BIO_ADDR
+variable to the getpeername() call.
+
+Fixes: CVE-2026-88822
+Fixes: 000ef7818b24 "BIO: Add BIO_dgram_detect_peer_addr API"
+Resolves: https://github.com/openssl/openssl/issues/33457
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Reviewed-by: Mounir Idrassi <mounir.idrassi@idrix.fr>
+Reviewed-by: Tom Cosgrove <tom.cosgrove@arm.com>
+Merge-date: Sat Nov  7 15:35:04 2026
+Merged-from: https://github.com/openssl/openssl/pull/33566
+(cherry picked from commit 6cfe188ea9aea3515bb528ac234fbae76aa6588a)
+---
+ crypto/bio/bss_dgram.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/crypto/bio/bss_dgram.c b/crypto/bio/bss_dgram.c
+index 968104a062086..6511219427f78 100644
+--- a/crypto/bio/bss_dgram.c
++++ b/crypto/bio/bss_dgram.c
+@@ -760,8 +760,8 @@ static long dgram_ctrl(BIO *b, int cmd, long num, void *ptr)
+         BIO_ADDR_make(&data->peer, BIO_ADDR_sockaddr((BIO_ADDR *)ptr));
+         break;
+     case BIO_CTRL_DGRAM_DETECT_PEER_ADDR: {
+-        BIO_ADDR xaddr, *p = &data->peer;
+-        socklen_t xaddr_len = sizeof(xaddr.sa);
++        BIO_ADDR xaddr = { 0 }, *p = &data->peer;
++        socklen_t xaddr_len = sizeof(xaddr);
+ 
+         if (BIO_ADDR_family(p) == AF_UNSPEC) {
+             if (getpeername(b->num, (void *)&xaddr.sa, &xaddr_len) == 0
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-88823.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-88823.patch
new file mode 100644
index 000000000000..bb84da6055f0
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-88823.patch
@@ -0,0 +1,77 @@
+From 159e1de0c448d7b9f09ad768c8e141def4aa1eb4 Mon Sep 17 00:00:00 2001
+From: Daniel Kubec <kubec@openssl.foundation>
+Date: Sat, 31 Oct 2026 19:16:53 +0100
+Subject: [PATCH] AES-GCM-SIV: no-op on zero-length update and clear stale AAD
+ on reuse
+
+The default-provider AES-GCM-SIV implementation treated a zero-length
+AAD update as a reset: aes_gcm_siv_aad() freed the AAD accumulated
+so far, cleared its length, and returned success.  This meant
+that an application passing AAD in multiple chunks, of which some
+might have zero length, would have the previous AAD chunks effectively
+unauthenticated.  Remove the AAD reset logic for zero-length updates.
+
+Also, on context reinitialization, the AAD was not reset, which meant
+that any AAD accumulated from the previous context usage were also
+included in the AAD of the new message.  This applied
+to a reinitialization with a new key or nonce, as well as
+to a reinitialization without either after a completed operation, which
+restarts the operation under the same key and nonce.  Reset the AAD
+reset in both cases.  A parameters-only reinitialization before
+the payload still keeps the AAD accumulated so far.
+
+Fixes: CVE-2026-88823
+Fixes: 0113ec8460a9 "Implement AES-GCM-SIV (RFC8452)"
+Co-authored-by: Mounir IDRASSI <mounir.idrassi@amcrypto.jp>
+Reviewed-by: Mounir Idrassi <mounir.idrassi@idrix.fr>
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Reviewed-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Wed Nov  4 12:15:48 2026
+Merged-from: https://github.com/openssl/openssl/pull/33456
+(cherry picked from commit ce58c02c5ba30efc0d020bb79a38d8a0b679cbea)
+---
+ providers/implementations/ciphers/cipher_aes_gcm_siv.c | 10 ++++++++++
+ .../implementations/ciphers/cipher_aes_gcm_siv_hw.c    |  7 +------
+ 2 files changed, 11 insertions(+), 6 deletions(-)
+
+diff --git a/providers/implementations/ciphers/cipher_aes_gcm_siv.c b/providers/implementations/ciphers/cipher_aes_gcm_siv.c
+index 484993e5a5e95..cdbaa9db945f3 100644
+--- a/providers/implementations/ciphers/cipher_aes_gcm_siv.c
++++ b/providers/implementations/ciphers/cipher_aes_gcm_siv.c
+@@ -99,6 +99,16 @@ static int ossl_aes_gcm_siv_init(void *vctx, const unsigned char *key, size_t ke
+ 
+     ctx->enc = enc;
+ 
++    /*
++     * Clear AAD when starting a new message or restarting after payload
++     * processing. Preserve pending AAD during parameter adjustments.
++     */
++    if (key != NULL || iv != NULL || ctx->used_enc || ctx->used_dec) {
++        OPENSSL_clear_free(ctx->aad, ctx->aad_len);
++        ctx->aad = NULL;
++        ctx->aad_len = 0;
++    }
++
+     if (key != NULL) {
+         if (keylen != ctx->key_len) {
+             ERR_raise(ERR_LIB_PROV, PROV_R_INVALID_KEY_LENGTH);
+diff --git a/providers/implementations/ciphers/cipher_aes_gcm_siv_hw.c b/providers/implementations/ciphers/cipher_aes_gcm_siv_hw.c
+index c1079e0e7874a..9cec707dd9bb6 100644
+--- a/providers/implementations/ciphers/cipher_aes_gcm_siv_hw.c
++++ b/providers/implementations/ciphers/cipher_aes_gcm_siv_hw.c
+@@ -114,13 +114,8 @@ static int aes_gcm_siv_aad(PROV_AES_GCM_SIV_CTX *ctx,
+     uint8_t *ptr;
+     uint64_t len64;
+ 
+-    /* length of 0 resets the AAD */
+-    if (len == 0) {
+-        OPENSSL_free(ctx->aad);
+-        ctx->aad = NULL;
+-        ctx->aad_len = 0;
++    if (len == 0)
+         return 1;
+-    }
+     to_alloc = UP16(ctx->aad_len + len);
+     /* need to check the size of the AAD per RFC8452 */
+     len64 = to_alloc;
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-95691.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-95691.patch
new file mode 100644
index 000000000000..37fab74c4589
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-95691.patch
@@ -0,0 +1,200 @@
+From f6244675833e097c2429a40d1b206d95385bd42f Mon Sep 17 00:00:00 2001
+From: Alexandr Nedvedicky <sashan@openssl.org>
+Date: Wed, 4 Nov 2026 23:43:24 +0100
+Subject: [PATCH] QUIC: covering CRYPTO frame retransmission may induce
+ use-after-free in record layer
+
+Function quic_read_record() obtains data from a QUIC stream via a call
+to ossl_sframe_set_peek(), which peeks at data in the receive stream
+buffer.  The _peek() caller receives a pointer into the receive stream
+buffer.  The read offset is not advanced, so the data in the buffer
+are considered not yet consumed.
+
+The quic_read_record() function is called by ssl3_read_bytes() to read
+TLS protocol messages, to process either handshake or key update
+messages.  The pointer used by the SSL record layer becomes stale
+(i.e., it refers to freed memory) if the QUIC stack receives a stream
+frame that overlaps the range from which bytes were retrieved
+by the _peek() operation: the insertion process replaces that range,
+releasing the old buffer and substituting it with the newly received
+one.
+
+The fix reintroduces a range locking mechanism that allows the record
+layer to mark bytes retrieved by the _peek() operation as locked.
+This allows the stream reassembly module to identify and discard
+overlapping bytes in a newly received stream frame before they
+are joined to the range.  This completely avoids overlap between
+ranges, so the join operation of two ranges never needs to discard
+the buffer.
+
+Fixes: CVE-2026-95691
+Reported-by: Filipe Casal <filipe.casal@trailofbits.com>
+Co-Authored-by: Filipe Casal <filipe.casal@trailofbits.com>
+Reviewed-by: Tomas Mraz <tomas@openssl.foundation>
+Reviewed-by: Andrew Dinh <andrewd@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Merge-date: Mon Nov  9 03:03:10 2026
+Merged-from: https://github.com/openssl/openssl/pull/33543
+(cherry picked from commit 54e283610044c828aab832000bbf3654e5abc9b5)
+---
+ include/internal/quic_strm_reas.h | 27 ++++++++++++++++++++
+ ssl/quic/quic_rstream.c           | 12 +++++++++
+ ssl/quic/quic_strm_reas.c         | 42 +++++++++++++++++++++++++++++++
+ 3 files changed, 81 insertions(+)
+
+diff --git a/include/internal/quic_strm_reas.h b/include/internal/quic_strm_reas.h
+index a2d958a7adc6d..c55a77600415a 100644
+--- a/include/internal/quic_strm_reas.h
++++ b/include/internal/quic_strm_reas.h
+@@ -28,6 +28,9 @@ typedef struct sframe_set_t {
+     size_t stream_chunks;
+     /* Offset of data not yet dropped */
+     uint64_t offset;
++    /* Range returned to a zero-copy caller and not released yet. */
++    UINT_RANGE locked_range;
++    unsigned int range_locked;
+     /* Cleanse data on release? */
+     int cleanse;
+     int move_buffers;
+@@ -74,6 +77,30 @@ int ossl_sframe_set_peek(SFRAME_SET *fs, void **iter,
+     UINT_RANGE *range, const unsigned char **data,
+     int *fin);
+ 
++/**
++ * ossl_sframe_set_lock_range() locks the first range of stream chunks
++ * so zero-copy caller can access them safely. While range is locked
++ * its chunks are protected from memory relocations which may occur
++ * during stream reassembly process. The stream reassembly process
++ * continues to work making sure following stream chunks are always
++ * appended.
++ * @param fs stream frame set that holds ranges.
++ * @param range range caller wants to lock, the range must be reachable
++ * for read operation.
++ * @returns 1 on success, 0 on failure (when range cannot be locked, because
++ * its end offset is past the gap, or range is locked)
++ */
++int ossl_sframe_set_lock_range(SFRAME_SET *fs, const UINT_RANGE *range);
++
++/**
++ * ossl_sframe_set_unlock_range() unlocks the stream chunks in the
++ * first range previously locked by ossl_sframe_set_lock_range().
++ * Stream reassembly is free to reallocate those chunks again.
++ * @param fs point to stream frame set with range collection
++ * @returns void
++ */
++void ossl_sframe_set_unlock_range(SFRAME_SET *fs);
++
+ /*
+  * moves reading offset to new position, discarding all consumed
+  * chunks (which end offset is less than offset).
+diff --git a/ssl/quic/quic_rstream.c b/ssl/quic/quic_rstream.c
+index 0fdceb650094d..47aaed3dcb8a1 100644
+--- a/ssl/quic/quic_rstream.c
++++ b/ssl/quic/quic_rstream.c
+@@ -135,6 +135,9 @@ int ossl_quic_rstream_read(QUIC_RSTREAM *qrs, unsigned char *buf, size_t size,
+ {
+     OSSL_TIME rtt = get_rtt(qrs);
+ 
++    if (qrs->fs.range_locked)
++        return 0;
++
+     if (!read_internal(qrs, buf, size, readbytes, fin, 1))
+         return 0;
+ 
+@@ -174,6 +177,9 @@ int ossl_quic_rstream_get_record(QUIC_RSTREAM *qrs,
+     size_t rec_len_;
+     int ok;
+ 
++    if (qrs->fs.range_locked)
++        return 0;
++
+     ok = ossl_sframe_set_peek(&qrs->fs, &iterator, &qrs->head_range, &record_,
+         fin);
+     if (ok == 0) {
+@@ -193,6 +199,8 @@ int ossl_quic_rstream_get_record(QUIC_RSTREAM *qrs,
+     }
+ 
+     rec_len_ = (size_t)(qrs->head_range.end - qrs->head_range.start);
++    if (!ossl_sframe_set_lock_range(&qrs->fs, &qrs->head_range))
++        return 0;
+     *rec_len = rec_len_;
+     *record = record_;
+ 
+@@ -211,6 +219,10 @@ int ossl_quic_rstream_release_record(QUIC_RSTREAM *qrs, size_t read_len)
+         offset = qrs->head_range.start + read_len;
+     }
+ 
++    if (!qrs->fs.range_locked)
++        return 0;
++
++    ossl_sframe_set_unlock_range(&qrs->fs);
+     if (!ossl_sframe_set_move_offset(&qrs->fs, offset))
+         return 0;
+ 
+diff --git a/ssl/quic/quic_strm_reas.c b/ssl/quic/quic_strm_reas.c
+index e54fefe433f3b..7d73fa00281a8 100644
+--- a/ssl/quic/quic_strm_reas.c
++++ b/ssl/quic/quic_strm_reas.c
+@@ -940,6 +940,27 @@ int ossl_sframe_set_insert(SFRAME_SET *fs, UINT_RANGE *r, OSSL_QRX_PKT *pkt,
+         r->start = fs->offset;
+     }
+ 
++    if (fs->range_locked
++        && r->start < fs->locked_range.end
++        && r->end > fs->locked_range.start) {
++        uint64_t overlap_end;
++        size_t overlap_len;
++
++        /* The checked-out range is the first readable chunk. */
++        assert(fs->locked_range.start == fs->offset);
++        assert(r->start >= fs->locked_range.start);
++
++        overlap_end = r->end < fs->locked_range.end
++            ? r->end
++            : fs->locked_range.end;
++        overlap_len = UINT64_TO_SIZE_T(overlap_end - r->start);
++
++        if (fs->cleanse)
++            OPENSSL_cleanse(deconst(data), overlap_len);
++        data += overlap_len;
++        r->start = overlap_end;
++    }
++
+     key_sr.sr_range = *r;
+ 
+     /*
+@@ -1228,6 +1249,24 @@ int ossl_sframe_set_peek(SFRAME_SET *fs, void **iterator,
+     return (range->start == range->end) ? 0 : 1;
+ }
+ 
++int ossl_sframe_set_lock_range(SFRAME_SET *fs, const UINT_RANGE *range)
++{
++    if (fs->range_locked
++        || range->start != fs->offset
++        || range->start >= range->end)
++        return 0;
++
++    fs->locked_range = *range;
++    fs->range_locked = 1;
++    return 1;
++}
++
++void ossl_sframe_set_unlock_range(SFRAME_SET *fs)
++{
++    assert(fs->range_locked);
++    fs->range_locked = 0;
++}
++
+ void ossl_sframe_set_destroy_ranges(SFRAME_SET *fs)
+ {
+     struct stream_range_t *sr, *save_sr;
+@@ -1253,6 +1292,9 @@ int ossl_sframe_set_move_offset(SFRAME_SET *fs, uint64_t new_offset)
+     if (new_offset == fs->offset)
+         return 1;
+ 
++    if (fs->range_locked)
++        return 0;
++
+     /*
+      * Offset can move forward within the continuous head range only.
+      * It can not move backward, into a gap or past the head range end.
diff --git a/pkgs/development/libraries/openssl/3.6/CVE-2026-95692.patch b/pkgs/development/libraries/openssl/3.6/CVE-2026-95692.patch
new file mode 100644
index 000000000000..d5846efb8d87
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.6/CVE-2026-95692.patch
@@ -0,0 +1,52 @@
+From 257a3427aa0ef8d9dd2ef5b3e2d1c021a221b116 Mon Sep 17 00:00:00 2001
+From: Norbert Pocs <norbertp@openssl.org>
+Date: Wed, 28 Oct 2026 14:04:53 +0400
+Subject: [PATCH] Reject unsupported IV lengths for AES-GCM-SIV
+
+AES-GCM-SIV only supports a 12 byte nonce, but the IV length was not
+among its settable parameters.  EVP_CTRL_AEAD_SET_IVLEN therefore
+reported success, while the provider ignored the value,
+and the subsequent init copied 12 bytes from the caller's IV buffer.
+A shorter IV buffer was over-read, and a longer one was silently
+truncated.
+
+Accept the IV length parameter and fail with PROV_R_INVALID_IV_LENGTH
+unless it is 12, as ChaCha20-Poly1305 already does.
+
+Fixes: CVE-2026-95692
+Co-Authored-by: Billy Bob Brumley <bbb.iki.fi>
+Signed-off-by: Norbert Pocs <norbertp@openssl.org>
+Reviewed-by: Eugene Syromiatnikov <esyr@openssl.org>
+Reviewed-by: Andrew Dinh <andrewd@openssl.org>
+Merge-date: Sun Nov  8 12:50:49 2026
+Merged-from: https://github.com/openssl/openssl/pull/33512
+(cherry picked from commit b8997895c2e8eb0f3f39189f6c0861c1aa51c268)
+---
+ .../implementations/ciphers/cipher_aes_gcm_siv.c   | 14 ++++++++++++++
+ 1 file changed, 14 insertions(+)
+
+diff --git a/providers/implementations/ciphers/cipher_aes_gcm_siv.c b/providers/implementations/ciphers/cipher_aes_gcm_siv.c
+index cdbaa9db945f3..437be68f4fa61 100644
+--- a/providers/implementations/ciphers/cipher_aes_gcm_siv.c
++++ b/providers/implementations/ciphers/cipher_aes_gcm_siv.c
+@@ -265,6 +265,20 @@ static int ossl_aes_gcm_siv_set_ctx_params(void *vctx, const OSSL_PARAM params[]
+             return 0;
+         }
+     }
++    p = OSSL_PARAM_locate_const(params, OSSL_CIPHER_PARAM_AEAD_IVLEN);
++    if (p != NULL) {
++        size_t iv_len;
++
++        if (!OSSL_PARAM_get_size_t(p, &iv_len)) {
++            ERR_raise(ERR_LIB_PROV, PROV_R_FAILED_TO_GET_PARAMETER);
++            return 0;
++        }
++        /* The nonce length can not be modified */
++        if (iv_len != sizeof(ctx->nonce)) {
++            ERR_raise(ERR_LIB_PROV, PROV_R_INVALID_IV_LENGTH);
++            return 0;
++        }
++    }
+     return 1;
+ }
+ 
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 1394e0caabfd..e9adc405b27f 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -535,6 +535,24 @@ in
         else
           ./3.5/use-etc-ssl-certs.patch
       )
+
+      # https://openssl-library.org/news/vulnerabilities/#2026
+      # https://github.com/openssl/openssl/releases/tag/openssl-3.5.10
+      ./3.6/CVE-2026-35190.patch
+      ./3.6/CVE-2026-84785.patch
+      ./3.6/CVE-2026-84786.patch
+      ./3.6/CVE-2026-88822.patch
+      ./3.6/CVE-2026-88823.patch
+      ./3.6/CVE-2026-95691.patch
+      ./3.6/CVE-2026-95692.patch
+      ./3.6/CVE-2026-107493.patch
+      ./3.6/CVE-2026-107494.patch
+      ./3.6/CVE-2026-107496.patch
+      ./3.6/CVE-2026-120666.patch
+      ./3.6/CVE-2026-120667-prep.patch
+      ./3.6/CVE-2026-120667.patch
+      ./3.6/CVE-2026-121482.patch
+      ./3.6/CVE-2026-124709.patch
     ];
 
     withDocs = true;
