From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Fri, 17 Oct 2025 19:00:11 +0000
Message-ID: <451118.c3416737603@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3416737603
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's some assertions in `TestOpenSSLMemoryLeaks.test_x25519_pubkey_from_private_key` and `TestOpenSSLMemoryLeaks.test_write_pkcs12_key_and_certificates`. [280i1ryj9gl098cnkrq8h75gky5jyrf1-python3.11-cryptography-40.0.1.log](https://github.com/user-attachments/files/22977902/280i1ryj9gl098cnkrq8h75gky5jyrf1-python3.11-cryptography-40.0.1.log)

If you're building on `staging-next`, the OpenSSL version was bumped to 3.6.0 in #447713. There are reports of memory leaks in OpenSSL 3.6.0 (see https://github.com/openssl/openssl/issues/28888, https://github.com/openssl/openssl/issues/28770, and https://github.com/openssl/openssl/issues/28757).

That could explain why I can build it by layering the `python311.tkinter` fix and this PR on top of `nixos-unstable` (I'm still using OpenSSL 3.5.2).

Another detail is that `ceph` uses cryptography v40 instead of the v45 that's on `nixos-unstable`... This could also be the cause of the memory leak...

EDIT: I'm currently building `ceph.python.pkgs.cryptography` with the previously mentioned OpenSSL bump to check if I can reproduce the build failure.
