From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Sat, 30 May 2026 08:18:43 +0000
Message-ID: <525790.c4582244907@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#issuecomment-4582244907
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me with:

```
error: hash mismatch in fixed-output derivation '/nix/store/pb0hkb5n7aldji7m24cpkly8br8lvxnf-matrix-tuwunel-1.7.0-vendor-staging.drv':
         specified: sha256-czCKzV/DCMJK0sN/jP5Jo98Zdii9DIAGAVnFnK0YtmY=
            got:    sha256-TAupXnAjpYU3afRb2oBRhmndgN0+EJJiKoivW8CTuVk=
error: Cannot build '/nix/store/jm1433xri42bqgs3gs31wgd731nps157-matrix-tuwunel-1.7.0-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0w9yq8cm8d2h1na2qgifhrfbzxzs89i8-matrix-tuwunel-1.7.0-vendor
error: Cannot build '/nix/store/hkfss4my67q8ghp3phbg35bkyac48fyk-matrix-tuwunel-1.7.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4sr4zswl8dh6imvbqzwpabsplaj63hb0-matrix-tuwunel-1.7.0
```

Weirdly enough, if I rebase this commit on top of the latest master, the expected checksum changes:

```
         specified: sha256-czCKzV/DCMJK0sN/jP5Jo98Zdii9DIAGAVnFnK0YtmY=
            got:    sha256-9tKdb/D2++c/lM7CxtS9fVOFLUsZ6j9SepC8mp8uKxw=
```

I have never seen this before.
