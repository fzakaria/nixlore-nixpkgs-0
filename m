From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: use openssl instead of libgcrypt
Date: Wed, 16 Sep 2026 11:09:23 +0000
Message-ID: <563841.r5221861746@nixpkgs.nixlore.dev>
In-Reply-To: <563841@nixpkgs.nixlore.dev>
References: <563841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563841#pullrequestreview-5221861746
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at upstream code:
https://github.com/dun/munge/blob/f4724adb855038307deab790551c86c0a7d19ea6/m4/x_ac_select_crypto_lib.m4#L1-L9

> Select either the Libgcrypt or OpenSSL cryptographic library.

https://github.com/dun/munge/blob/f4724adb855038307deab790551c86c0a7d19ea6/src/common/crypto.h#L36-L38

So these are exclusive, we can't have both, which is good.

Looking at `src/common/crypto.c`/`src/munged/random.c` and others, the crypto functions are abstracted away and guarded by `#ifdef`, providing an identical interface to munge and consumers.

Cross compile still works too. I see nothing going against this change.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
