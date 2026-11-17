From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Tue, 17 Nov 2026 06:14:32 +0000
Message-ID: <462576.rc4596036056@nixpkgs.nixlore.dev>
In-Reply-To: <462576.rc3792468583@nixpkgs.nixlore.dev>
References: <462576@nixpkgs.nixlore.dev> <462576.rc3792468583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576#discussion_r4596036056
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # use pkg-config for all systems
>      ./always-check-for-pkg-config-128.patch
>      ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot-128.patch
> +
> +    # Add support for --rust-{host,target}-triplet
> +    ./add-rust-triplet-options.patch

```
puna@Yubel ~> file /nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140
/nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140: ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/brm6psrd3b9kgixqnwlff7pirdprzdz3-glibc-2.44-57/lib/ld64.so.1, BuildID[sha1]=4fb697de964de79b6817aae963ba53a8571e9447, for GNU/Linux 3.10.0, not stripped
puna@Yubel ~> /nix/store/byz9ax7ssqrbxah5wwczkl2751529kyi-spidermonkey-140.17.0/bin/js140
js> os.system("uname -a")
Linux Yubel 7.3.3+deb14-powerpc64 #1 SMP PREEMPT Debian 7.3.3-1 (2026-11-07) ppc64 GNU/Linux
0
js> console.log([] == ![])
true
js> 
```

That sure is JavaScript alright. :)
