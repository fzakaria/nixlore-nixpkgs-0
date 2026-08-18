From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Tue, 18 Aug 2026 22:34:02 +0000
Message-ID: <554085.c5334914763@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5334914763
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting...
https://github.com/thkukuk/account-utils/blob/3914e08fba5f2b89644ef34330af96cf85d34098/src/pwaccessd.c#L417-L418

https://man.archlinux.org/man/crypt_checksalt.3.en#CRYPT_SALT_INVALID

> crypt_checksalt checks the setting string against the system configuration and reports whether the hashing method and parameters it specifies are acceptable. It is intended to be used by programs such as [login(1)](https://man.archlinux.org/man/login.1.en) to determine whether the user's passphrase should be re-hashed using the currently preferred hashing method.

I'll have to reproduce this in a VM, i don't use homed currently. Do you know what homed uses as salt/hash format, and whether you can override that? Specifically, the entry:

`skye:$6$..` or whatever in `/etc/shadow`. I am ONLY interested in the contents following the first `$`. The rest of that is your salt/hash of your password. While that is fine to post if your hashing algorithm and password are strong, you generally don't want to post that part. But knowing the hash format (`$6$` for sha512, `$y$` for yescrypt, etc) would be good to narrow this down, ideally finding a reproducer with just `libgcrypt` and e.g. openssl to generate a hash, not a full homed/account-utils installation.

Like, i'd have expected yescrypt or something. But definitely needs testing.
