From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: add dev output to fix static build
Date: Thu, 14 Aug 2025 18:00:32 +0000
Message-ID: <433640.c3189397180@nixpkgs.nixlore.dev>
In-Reply-To: <433640@nixpkgs.nixlore.dev>
References: <433640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433640#issuecomment-3189397180
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the closure size of `pkgs.pkgsStatic.bubblewrap` dramatically.

Before:

```
$ nix-store -qR /nix/store/shy641wv94cifwcvc3s0m4rckp1sv2sg-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0
/nix/store/0hh4fq8kn7zsxdg0r7yxs0ljbyzghrg1-libselinux-static-x86_64-unknown-linux-musl-3.8.1-bin
/nix/store/0v1n2hbp33j87hlbnfxc1img26sis2jm-pcre2-static-x86_64-unknown-linux-musl-10.44
/nix/store/44dnsx0ig1ghhxiv3g3pilhghxss8nnj-bash-static-x86_64-unknown-linux-musl-5.2p37
/nix/store/5237l27x4d784ncx0kh1q66rl88ag74k-bash-completion-static-x86_64-unknown-linux-musl-2.16.0
/nix/store/ijbrwlxnxfpg2l2bnv57w245prgcr5h9-pcre2-static-x86_64-unknown-linux-musl-10.44-bin
/nix/store/5rsqahrh7skpnpmqqv63idadcnhqi0nw-pcre2-static-x86_64-unknown-linux-musl-10.44-dev
/nix/store/8mk5idamlydiwfffdxi0gavxw0af21ki-libsepol-static-x86_64-unknown-linux-musl-3.8.1
/nix/store/g9fkd8j29j0dmln6xinp3mk7qcpwfizz-tzdata-2025b
/nix/store/cdc7y6g5bmdyyxblrsqasdz9fa5p5ydj-libcap-static-x86_64-unknown-linux-musl-2.75
/nix/store/ginmqq46mkhhir7m1z3jxbhixr33jkb4-libsepol-static-x86_64-unknown-linux-musl-3.8.1-bin
/nix/store/ja32mayxml0b7k893ffvlay2vn64nkc9-libsepol-static-x86_64-unknown-linux-musl-3.8.1-dev
/nix/store/skmc2sr7z4p04v6lh2jm81fdvrk3xwwl-libselinux-static-x86_64-unknown-linux-musl-3.8.1
/nix/store/ygkdisg7zi2g1kakyw8fibrm6dlpz87p-musl-fts-static-x86_64-unknown-linux-musl-1.2.7
/nix/store/ldlqcam9xkgngnhg01cc3f4yqfkwajqi-libselinux-static-x86_64-unknown-linux-musl-3.8.1-dev
/nix/store/sj4qn13vglz5ynqq3df91gimib5z6llm-libcap-static-x86_64-unknown-linux-musl-2.75-lib
/nix/store/xpgb4nf4749p00x4mmj7zsbfr2g0rcbk-libcap-static-x86_64-unknown-linux-musl-2.75-dev
/nix/store/shy641wv94cifwcvc3s0m4rckp1sv2sg-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0
$ nix-store -qR /nix/store/shy641wv94cifwcvc3s0m4rckp1sv2sg-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0 | xargs tar c | wc -c
28723200
```

After:

```
$ nix-store -qR /nix/store/y61h0w7p9bgjisndx6dw9m00d3r0m41s-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0
/nix/store/y61h0w7p9bgjisndx6dw9m00d3r0m41s-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0
$ nix-store -qR /nix/store/y61h0w7p9bgjisndx6dw9m00d3r0m41s-bubblewrap-static-x86_64-unknown-linux-musl-0.11.0 | xargs tar c | wc -c
245760
```

So we have a reduction from 28 MiB to 240 KiB.
