From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 15:57:57 +0000
Message-ID: <583203.c6635352500@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6635352500
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could this commit be relevant?
in changlog 7.3 https://cdn.kernel.org/pub/linux/kernel/v7.x/ChangeLog-7.3
```
commit 2f204fe718f5bf519013cc2536ad7bb2cbb51661
Author: Eric Biggers <ebiggers@kernel.org>
Date:   Mon Jun 22 16:48:03 2026 -0700

    crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1
    
    AF_ALG is a frequent source of vulnerabilities and a maintenance
    nightmare.  It exposes far more functionality to userspace than ever
    should have been exposed, especially to unprivileged processes.  Recent
    exploits have targeted kernel internal implementation details like
    "authencesn" that have zero use case for userspace access.
    
    Fortunately, AF_ALG is rarely used in practice, as userspace crypto
    libraries exist.  And when it is used, only some functionality is known
    to be used, and many users are known to hold capabilities already.
    iwd for example requires CAP_NET_ADMIN and has a known algorithm list
    (https://lore.kernel.org/linux-crypto/bcbbef00-5881-421b-8892-7be6c04b832d@gmail.com/).
    
    Thus, let's restrict the set of allowed algorithms by default, depending
    on the capabilities held.
    
    Add a sysctl /proc/sys/crypto/af_alg_restrict with meaning:
    
        0: unrestricted
        1: limited functionality
        2: completely disabled
    
    Set the default value to 1, which enables an algorithm allowlist for
    unprivileged processes and a slightly longer allowlist for privileged
    processes.
    
    Note that the list may be tweaked in the future.  However, the common
    use cases such as iwd and bluez are taken into account already.  I've
    tested that iwd still works with the default value of 1.
    
    Signed-off-by: Eric Biggers <ebiggers@kernel.org>
    Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
```
