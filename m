From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypt4gh: init at 1.7
Date: Tue, 02 Sep 2025 17:42:45 +0000
Message-ID: <439484.c3246247307@nixpkgs.nixlore.dev>
In-Reply-To: <439484@nixpkgs.nixlore.dev>
References: <439484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439484#issuecomment-3246247307
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI should be green now I've added a commit making me a maintainer to this PR as well, and fixed the formatting, however the tests still aren't running yet.

From the looks of the logs when I build with installCheckPhase uncommented, (below), the `crypt4gh` executable is not available in the testing environment. I'm not sure how to make it available here.
```
Running phase: installCheckPhase
1..15
not ok 1 Bob sends a secret message to Alice, buried in some random data
# (in test file tests/edit_list.bats, line 35)
#   `crypt4gh decrypt --sk ${ALICE_SECKEY} < $TESTFILES/message.bob.c4gh > $TESTFILES/message.alice' failed with status 127
# Warning: Using a passphrase in an environment variable is insecure
# /build/source/tests/edit_list.bats: line 35: crypt4gh: command not found
not ok 2 Bob sends a secret (random) 10MB file to Alice
# (in test file tests/full_file.bats, line 25)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
# /build/source/tests/full_file.bats: line 25: crypt4gh: command not found
not ok 3 Bob sends the testfile secretly to Alice
# (in test file tests/full_file.bats, line 43)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} < $TESTFILE > $TESTFILES/message.c4gh' failed with status 127
# /build/source/tests/full_file.bats: line 43: crypt4gh: command not found
not ok 4 Bob encrypts the testfile for himself and reencrypts it for Alice
# (in test file tests/full_file.bats, line 61)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} < $TESTFILE > $TESTFILES/message.bob.c4gh' failed with status 127
# /build/source/tests/full_file.bats: line 61: crypt4gh: command not found
not ok 5 Bob sends a secret (random) 10MB file to Alice, without his key
# (in test file tests/full_file.bats, line 83)
#   `crypt4gh encrypt --recipient_pk ${ALICE_PUBKEY} < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
# /build/source/tests/full_file.bats: line 83: crypt4gh: command not found
not ok 6 Bob sends the testfile secretly (with separate header and data) to Alice
# (in test file tests/header_stream.bats, line 23)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} --header $TESTFILES/header.alice.c4gh < $TESTFILE > $TESTFILES/data.c4gh' failed with status 127
# /build/source/tests/header_stream.bats: line 23: crypt4gh: command not found
not ok 7 Bob encrypts the testfile for himself (with separate header) and reencrypts the header for Alice
# (in test file tests/header_stream.bats, line 41)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} --header $TESTFILES/header.bob.c4gh < $TESTFILE > $TESTFILES/data.c4gh' failed with status 127
# /build/source/tests/header_stream.bats: line 41: crypt4gh: command not found
not ok 8 Bob sends a secret (random) 10MB file to Alice, using his ssh-key
# (in test file tests/keys.bats, line 32)
#   `crypt4gh encrypt --sk $TESTFILES/bob.sshkey --recipient_pk ${ALICE_PUBKEY} < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
# /build/source/tests/keys.bats: line 32: crypt4gh: command not found
not ok 9 Bob sends a secret (random) 10MB file to Alice, using Alice's ssh-key
# (in test file tests/keys.bats, line 59)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk $TESTFILES/alice.sshkey.pub < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
# /build/source/tests/keys.bats: line 59: crypt4gh: command not found
not ok 10 Bob sends a secret (random) 10MB file to Alice, both using their ssh-keys
# (in test file tests/keys.bats, line 89)
#   `crypt4gh encrypt --sk $TESTFILES/bob.sshkey --recipient_pk $TESTFILES/alice.sshkey.pub < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
# /build/source/tests/keys.bats: line 89: crypt4gh: command not found
not ok 11 Bob sends the testfile secretly to himself and Alice
# (in test file tests/multiple_recipients.bats, line 23)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} --recipient_pk ${ALICE_PUBKEY} < $TESTFILE > $TESTFILES/message.c4gh' failed with status 127
# /build/source/tests/multiple_recipients.bats: line 23: crypt4gh: command not found
not ok 12 Bob encrypts the testfile for himself and reencrypts it for himself and Alice
# (in test file tests/multiple_recipients.bats, line 48)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} < $TESTFILE > $TESTFILES/message.bob.c4gh' failed with status 127
# /build/source/tests/multiple_recipients.bats: line 48: crypt4gh: command not found
not ok 13 Bob sends only the Bs from the testfile secretly to Alice
# (in test file tests/segments.bats, line 24)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} --range 65536-131073 < $TESTFILE > $TESTFILES/message.b.c4gh' failed with status 127
# /build/source/tests/segments.bats: line 24: crypt4gh: command not found
not ok 14 Bob sends one A, all Bs, one C, from the testfile secretly to Alice
# (in test file tests/segments.bats, line 49)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} --range 65535-131074 < $TESTFILE > $TESTFILES/message.abbbc.c4gh' failed with status 127
# /build/source/tests/segments.bats: line 49: crypt4gh: command not found
not ok 15 Bob rearranges the encrypted testfile to send one A, all Bs, one C, to Alice
# (in test file tests/segments.bats, line 68)
#   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} < $TESTFILE > $TESTFILES/message.bob.c4gh' failed with status 127
# /build/source/tests/segments.bats: line 68: crypt4gh: command not found
error: builder for '/nix/store/3ii7ffsp9qbl13dvryri3w5m1n0p4ig8-python3.13-crypt4gh-1.7.drv' failed with exit code 1;
       last 25 log lines:
       > # /build/source/tests/keys.bats: line 59: crypt4gh: command not found
       > not ok 10 Bob sends a secret (random) 10MB file to Alice, both using their ssh-keys
       > # (in test file tests/keys.bats, line 89)
       > #   `crypt4gh encrypt --sk $TESTFILES/bob.sshkey --recipient_pk $TESTFILES/alice.sshkey.pub < $TESTFILES/random.10MB > $TESTFILES/random.10MB.c4gh' failed with status 127
       > # /build/source/tests/keys.bats: line 89: crypt4gh: command not found
       > not ok 11 Bob sends the testfile secretly to himself and Alice
       > # (in test file tests/multiple_recipients.bats, line 23)
       > #   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} --recipient_pk ${ALICE_PUBKEY} < $TESTFILE > $TESTFILES/message.c4gh' failed with status 127
       > # /build/source/tests/multiple_recipients.bats: line 23: crypt4gh: command not found
       > not ok 12 Bob encrypts the testfile for himself and reencrypts it for himself and Alice
       > # (in test file tests/multiple_recipients.bats, line 48)
       > #   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} < $TESTFILE > $TESTFILES/message.bob.c4gh' failed with status 127
       > # /build/source/tests/multiple_recipients.bats: line 48: crypt4gh: command not found
       > not ok 13 Bob sends only the Bs from the testfile secretly to Alice
       > # (in test file tests/segments.bats, line 24)
       > #   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} --range 65536-131073 < $TESTFILE > $TESTFILES/message.b.c4gh' failed with status 127
       > # /build/source/tests/segments.bats: line 24: crypt4gh: command not found
       > not ok 14 Bob sends one A, all Bs, one C, from the testfile secretly to Alice
       > # (in test file tests/segments.bats, line 49)
       > #   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${ALICE_PUBKEY} --range 65535-131074 < $TESTFILE > $TESTFILES/message.abbbc.c4gh' failed with status 127
       > # /build/source/tests/segments.bats: line 49: crypt4gh: command not found
       > not ok 15 Bob rearranges the encrypted testfile to send one A, all Bs, one C, to Alice
       > # (in test file tests/segments.bats, line 68)
       > #   `crypt4gh encrypt --sk ${BOB_SECKEY} --recipient_pk ${BOB_PUBKEY} < $TESTFILE > $TESTFILES/message.bob.c4gh' failed with status 127
       > # /build/source/tests/segments.bats: line 68: crypt4gh: command not found
       For full logs, run:
         nix log /nix/store/3ii7ffsp9qbl13dvryri3w5m1n0p4ig8-python3.13-crypt4gh-1.7.drv

```
