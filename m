From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Thu, 08 Oct 2026 12:59:30 +0000
Message-ID: <571541.r5456941137@nixpkgs.nixlore.dev>
In-Reply-To: <571541@nixpkgs.nixlore.dev>
References: <571541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571541#pullrequestreview-5456941137
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!

`smartlog` in my nixpkgs checkout renders.
```console
$ /nix/store/d35ilij3k02z1l1ibyhpgx5ycvsdvszq-git-branchless-0.11.1/bin/git-branchless smartlog c8be431
⋮
◆ c8be431 13h (ᐅ master) git-branchless: un-vendor libgit2 and libz, enable __structuredAttrs
```

Binary is linked dynamically against libgit2 and libz.
```console
$ libtree -p /nix/store/d35ilij3k02z1l1ibyhpgx5ycvsdvszq-git-branchless-0.11.1/bin/git-branchless
/nix/store/d35ilij3k02z1l1ibyhpgx5ycvsdvszq-git-branchless-0.11.1/bin/git-branchless 
└── /nix/store/r04g2avwnxqafway7jq0m8c26pqqfrw5-libgit2-1.9.7-lib/lib/libgit2.so.1.9 [runpath]
    ├── /nix/store/wgw25d181h0qks7qsfp1bh7c5nd3f0s7-zlib-1.3.2/lib/libz.so.1 [runpath]
    ├── /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libssl.so.3 [runpath]
    │   ├── /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libcrypto.so.3 [runpath]
    │   │   └── /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libpthread.so.0 [runpath]
    │   └── /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libpthread.so.0 [runpath]
    ├── /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libcrypto.so.3 [runpath]
    ├── /nix/store/6vqggv3cdqkh098nm8brbs2mwhn6bciy-libssh2-1.11.1/lib/libssh2.so.1 [runpath]
    │   ├── /nix/store/wgw25d181h0qks7qsfp1bh7c5nd3f0s7-zlib-1.3.2/lib/libz.so.1 [runpath]
    │   ├── /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libssl.so.3 [runpath]
    │   └── /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libcrypto.so.3 [runpath]
    ├── /nix/store/7v8b5idfzwfl06hx6n0cvd5ikd5p0sbg-pcre2-10.48/lib/libpcre2-8.so.0 [runpath]
    │   └── /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libpthread.so.0 [runpath]
    ├── /nix/store/dsamg7ahj9fxvxa2rpmlszpkavzf308r-llhttp-9.4.3/lib/libllhttp.so.9.4 [runpath]
    └── /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/librt.so.1 [runpath]
```

Static build also works when ignoring the (unused) `git` dependency.
```nix
pkgsStatic.git-branchless.override { git = ""; }
# alternatively use git from the build host, but at the moment doCheck = false, so this won't be used either way
pkgsStatic.git-branchless.override { git = pkgsBuildHost.git; }
```

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
