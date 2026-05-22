From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.12.12 -> 8.12.21
Date: Fri, 22 May 2026 14:48:51 +0000
Message-ID: <522452.c4519733688@nixpkgs.nixlore.dev>
In-Reply-To: <522452@nixpkgs.nixlore.dev>
References: <522452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522452#issuecomment-4519733688
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, I think they repackaged it.
```
% curl -sI https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.21.x64.tar.gz | grep '^last-modified'
last-modified: Thu, 21 May 2026 17:31:47 GMT
```
It's not easy to mistakenly put a wrong hash into the commit because update-sources.py also verifies the PGP signature.
```
% grep -A 10 -F 'def download' update-sources.py
def download(channel, os, version, arch):
    url = mk_url(channel, os, version, arch)
    store_path_tarball, hash = nix_store_prefetch(url)

    # Linux release tarballs come with detached PGP signatures.
    if os == "linux":
        store_path_sig, _ = nix_store_prefetch(url + ".sig")
        PGP().verify(store_path_sig, store_path_tarball)

    return url, hash
```
Yeah, there are two '1password-8.12.21.x64.tar.gz' files now:
```
% find /nix/store -name '*1password-8.12.21.x64.tar.gz*' | xargs ls -l --time=birth
-r--r--r-- 2 root root      3532 May 20 19:20 /nix/store/ck775h1jcwxq7snwx314fjl9xf1dy789-1password-8.12.21.x64.tar.gz.drv
-r--r--r-- 2 root root 199200773 May 22 07:29 /nix/store/k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64.tar.gz
-r--r--r-- 2 root root       566 May 20 19:20 /nix/store/qlc1q2xkpa3sqq4qyzgy1hqmrcmwfg8k-1password-8.12.21.x64.tar.gz.sig
-r--r--r-- 2 root root 199199541 May 20 19:20 /nix/store/wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64.tar.gz
```
Let's verify if the previous one actually came with a valid PGP signature:
```
% curl -so /dev/shm/1p.asc https://downloads.1password.com/linux/keys/1password.asc
% sq --batch --home=none verify --signer-file=/dev/shm/1p.asc --signature-file=/nix/store/qlc1q2xkpa3sqq4qyzgy1hqmrcmwfg8k-1password-8.12.21.x64.tar.gz.sig /nix/store/wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64.tar.gz
Authenticated signature made by 3FEF9748469ADBE15DA7CA80AC2D62742012EA22 (Code signing for 1Password <codesign@1password.com>)

1 authenticated signature.
```
It did.

Great job, 1Password.
