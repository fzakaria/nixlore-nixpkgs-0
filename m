From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 20:40:35 +0000
Message-ID: <533028.c4745951528@nixpkgs.nixlore.dev>
In-Reply-To: <533028@nixpkgs.nixlore.dev>
References: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028#issuecomment-4745951528
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `narHash` in that output matches what the `.narinfo` lists as the correct hash:
```console
$ nix hash convert --to nix32 "sha256-PohT+h/905Ur6UJHVJZEjHPt/O9saQaoil5YIpEAWr0="
1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y
```

I just tried extracting the `.nar.zst` file, and it doesn't even have anything to do with `openapv` - it contains `keyutils.lib` instead:
```
$ zstdcat ~/Downloads/1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw.nar.zst | nix-store --restore ~/Desktop/openapv
$ ls -alR ~/Desktop/openapv
/Users/rhys/Desktop/openapv:
total 0
drwxr-xr-x  3 rhys staff   96 Jun 18 16:32 .
drwx------ 78 rhys staff 2496 Jun 18 16:32 ..
drwxr-xr-x  6 rhys staff  192 Jun 18 16:32 lib

/Users/rhys/Desktop/openapv/lib:
total 92
drwxr-xr-x 6 rhys staff   192 Jun 18 16:32 .
drwxr-xr-x 3 rhys staff    96 Jun 18 16:32 ..
-rw-r--r-- 1 rhys staff 17250 Jun 18 16:32 libkeyutils.a
lrwxr-xr-x 1 rhys staff    19 Jun 18 16:32 libkeyutils.so -> libkeyutils.so.1.10
lrwxr-xr-x 1 rhys staff    19 Jun 18 16:32 libkeyutils.so.1 -> libkeyutils.so.1.10
-rwxr-xr-x 1 rhys staff 72704 Jun 18 16:32 libkeyutils.so.1.10
```

I just checked [the `.narinfo` for _that_ package/output](https://cache.nixos.org/5gf7jvhvncp4c0lxjws5cyz33s3fdghj.narinfo), and its hash matches the archive I'm getting back. In fact, it's the same archive: both lines have the exact same `URL:` line, and the file is named after the `keyutils.lib` hash. If I guess the URL for the `openapv` one based on the hash it's supposed to have, I get the correct archive back ([download](https://cache.nixos.org/nar/1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y.nar.zst)). Not sure why the `.narinfo` is wrong.
