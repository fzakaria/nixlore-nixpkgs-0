From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openssl
Date: Wed, 22 Oct 2025 22:43:26 +0000
Message-ID: <453684.c3434437637@nixpkgs.nixlore.dev>
In-Reply-To: <453684@nixpkgs.nixlore.dev>
References: <453684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453684#issuecomment-3434437637
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 could you please explain how ksh / bmake PR is related here?

btw I hit another failure on staging on x86_64-linux, wonder if it's related:

```
        # received event SSL_POLL_EVENT_EC 
        # INFO:  @ test/quic_multistream_test.c:5931
        # received event SSL_POLL_EVENT_EC 
        # INFO:  @ test/quic_multistream_test.c:5931
        # received event SSL_POLL_EVENT_EC 
        # INFO:  @ test/quic_multistream_test.c:5931
        # received event SSL_POLL_EVENT_EC 
        # INFO:  @ test/quic_multistream_test.c:5931
        # received event SSL_POLL_EVENT_EC 
        # ERROR:  @ test/quic_multistream_test.c:5939
        # shutdown time exceeded 5sec
        # 
        # ERROR: (bool) 'ok == true' failed @ test/quic_multistream_test.c:1260
        # false
        # ERROR:  @ test/quic_multistream_test.c:2056
        # failed in script "script 88" at op 17, thread -1
        # 
        # 
        # INFO:  @ test/quic_multistream_test.c:2079
        # client side is closed: 0(NO_ERROR)/0(PADDING), local, app, reason: "-"
        # ERROR: (bool) 'run_script_worker(&h, script, script_name, -1) == true' failed @ test/quic_multistream_test.c:2133
        # false
        # INFO:  @ test/quic_multistream_test.c:6216
        # Running script 88 (order=0, blocking=1)
#         # OPENSSL_TEST_RAND_SEED=1761172425
#         not ok 390 - iteration 350
        # INFO:  @ test/quic_multistream_test.c:1201
        # script "script 88" finished on thread -1
#         ok 391 - iteration 351
#         ok 392 - iteration 352
#     # OPENSSL_TEST_RAND_SEED=1761172425
#     not ok 2 - test_script
../../util/wrap.pl ../../test/quic_multistream_test ../../test/certs/servercert.pem ../../test/certs/serverkey.pem => 1
not ok 1

#   Failed test at test/recipes/70-test_quic_multistream.t line 32.
ok 2 # skip not running CI tests
# Looks like you failed 1 test of 2.
Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests 
        (less 1 skipped subtest: 0 okay)

```
