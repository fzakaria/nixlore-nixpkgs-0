From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {go,go_latest}: Default to gccgo on platforms that normal Go doesn't support
Date: Thu, 20 Nov 2025 11:34:35 +0000
Message-ID: <461644.c3557517437@nixpkgs.nixlore.dev>
In-Reply-To: <461644@nixpkgs.nixlore.dev>
References: <461644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461644#issuecomment-3557517437
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On powerpc64-linux:

```
puna@Yubel ~/D/nixpkgs2 (fix/default-go-ppc64)> nix-build \
                                                      --option allow-import-from-derivation false \
                                                      --no-out-link \
                                                      --max-jobs 1 --cores 2 \
                                                      . -A gotree
/nix/store/m8i26pninnv0msxhq5kv0wc7af0pv2bw-gotree-1.4.3
puna@Yubel ~/D/nixpkgs2 (fix/default-go-ppc64)> ldd /nix/store/m8i26pninnv0msxhq5kv0wc7af0pv2bw-gotree-1.4.3/bin/gt | grep gccgo
        libgo.so.23 => /nix/store/y0l45y2a71naq6q5jbw49r9nr35knbq3-gccgo-14.3.0/lib/libgo.so.23 (0x00003fff93830000)
puna@Yubel ~/D/nixpkgs2 (fix/default-go-ppc64)> /nix/store/m8i26pninnv0msxhq5kv0wc7af0pv2bw-gotree-1.4.3/bin/gt pkgs/servers/mir/
├──   1001-mir-2_15-Fix-ignored-return-value-of-std-lock_guard.patch
├──   1002-mir-2_15-Add-missing-includes-for-algorithm.patch
├──   1003-mir-2_15-calloc-args-in-right-order.patch
├──   common.nix
├──   default.nix
└──   update.sh
```
