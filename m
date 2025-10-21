From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Tue, 21 Oct 2025 07:54:52 +0000
Message-ID: <453782.c3425268489@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3425268489
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh... 10.1p1 vs 10.1p2 was the difference, I had the newer one in my staging.

In any case, it works:

```
# export TPM2_PKCS11_STORE=/etc/tpm2-pkcs11; export TPM2_PKCS11_BACKEND=esysdb; ./result/bin/ssh-agent -P $(realpath ./tpm2-pkcs11/lib/libtpm2_pkcs11.so) bash

# ./result/bin/ssh-add -s $(realpath ./tpm2-pkcs11/lib/libtpm2_pkcs11.so)
Enter passphrase for PKCS#11: 
Card added: /nix/store/pyflfrb68rrzhjwn4yn7aig9jqxv4w5x-tpm2-pkcs11-1.9.1/lib/libtpm2_pkcs11.so.0.0.0

# ./result/bin/ssh -A user@host
# (works)
```

But now I actually think the tests may not be correct(!!!!) because there's this new -P parameter to ssh-agent that allows you to allowlist a PKCS#11 module but um.. https://github.com/openssh/openssh-portable/blob/dc9af8fb0436013afb544248e0afc2fd02a1a8fa/regress/test-exec.sh#L1029 it's not added.

And if you specify the wrong path it does this:

```
./result/bin/ssh-add -s ./tpm2-pkcs11/lib/libtpm2_pkcs11.so 
Enter passphrase for PKCS#11: 
Could not add card "./tpm2-pkcs11/lib/libtpm2_pkcs11.so": agent refused operation
```

Which is exactly the behavior of the test.
