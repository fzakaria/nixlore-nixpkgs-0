From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Package updates
Date: Wed, 12 Aug 2026 22:31:35 +0000
Message-ID: <547879.c5273545984@nixpkgs.nixlore.dev>
In-Reply-To: <547879@nixpkgs.nixlore.dev>
References: <547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547879#issuecomment-5273545984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reprorucer is `stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.flex` attribute (I use `flex` in early `gcc` derivation definition locally):

```
$ nix build --no-link github:NixOS/nixpkgs/staging#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.flex
...
       > /nix/store/giha2m3b8ggzcjw7bh7g13p3ifzb0lq6-binutils-patchelfed-ld-2.46/bin/ld.bfd: /nix/store/5wia2z8cb8sawn55z9wy6yv1kmbl27v8-libxcrypt-4.5.2/lib/libcrypt.so: undefined reference to `__memset_explicit_chk@GLIBC_2.43'
       > collect2: error: ld returned 1 exit status
```

While `staging-next` just works:

```
$ nix build --no-link github:NixOS/nixpkgs/staging-next#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.flex
```
