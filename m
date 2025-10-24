From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 22:11:26 +0000
Message-ID: <453372.c3445074213@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445074213
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's https://nix.dev/manual/nix/2.32/command-ref/new-cli/nix3-bundle but, sadly, it's Linux-only.

You may try to copy, recursively, all paths returned by `nix-store --query --requisites result/`, making sure that they are copied under `/nix/store` (build artifacts are not relocatable).

E.g. in my case it would be:

```
/nix/store/01x137jgpx7xhck6p42pgpb3whnkiyqy-openssl-3.6.0
/nix/store/m0qddr3nxs6gfz1xjw90j206fb407fip-libevent-2.1.12
/nix/store/0wlwrwka2yqarslzr89igg6b1n6a7h5m-unbound-1.24.0-lib
/nix/store/17v2ihbd4ghh7fziv129qcd2gs9a6rbj-libtasn1-4.20.0
/nix/store/5a99ks22failf63mbvq0hbf45m4wgl7v-libresolv-83
/nix/store/5vngyrjyi1cwxpmn5zxi874wd9hndajj-dns-root-data-2025-04-14
/nix/store/f6dybgh0x0kcp1g7vp426vb495c7mwa8-libiconv-109
/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3
/nix/store/jl1421wiawqdgasrqqwd4d4jznvimfma-gettext-0.25.1
/nix/store/q251qd2bypx2w7zsbkpah1hf4909rvmp-libffi-39
/nix/store/az9317yh8n1m95kb072gsj6m82zq9a6i-p11-kit-0.25.9
/nix/store/jyq4rjvwky8v61zi1s8j3ibzhgizccfr-zlib-1.3.1
/nix/store/vm05hk5jfs5s1mwsx4d5qqzv2mh7ar93-libiconv-1.17
/nix/store/l542mvhfpvmd4sd3zilpifnw219ng31r-libunistring-1.4
/nix/store/ylp2h0mfjgsk4bbhp0z37ivnkprg98sz-gmp-with-cxx-6.3.0
/nix/store/mamb32bj7if0s6714b8awcwqr0swg6ac-nettle-3.10.2
/nix/store/pai4rvsx898lvnr8wsn151f7dgck1p62-libidn2-2.3.8
/nix/store/ja11bvgpsicmvnrp1n9ifby41qrcv3gf-gnutls-3.8.10
/nix/store/sql25h6l2vvh4vyin4k38ncnmfil202a-cups-2.4.14-lib
/nix/store/x2995wj47yriim3q4qmj96j4121pa07r-firefox-unwrapped-144.0
```

Then `open /nix/store/x2995wj47yriim3q4qmj96j4121pa07r-firefox-unwrapped-144.0/Applications/Firefox.app`.

---

Another tip for debugging: you can do `nix-build -A firefox-unwrapped.all` and get `results-symbols` link referring to symbols that can be loaded into `ministack`.
