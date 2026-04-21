From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Tue, 21 Apr 2026 11:51:27 +0000
Message-ID: <507728.c4288293470@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4288293470
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did small clarification: https://github.com/NixOS/nixpkgs/compare/fa784b17e3a89d3aa875c8a75f0bb04a37c7b35d..3eea818696141251e12f4f5f257c5081b19ca99c

----

So I poked around to see how other packages deal with this and couldn't find a clean way out, I think we just have to keep the `permittedInsecurePackages` requirement (and maybe add `openssl-1.1.1w` to https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix so hydra caches the build, https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/kanidm does this for EOL versions at https://github.com/NixOS/nixpkgs/blob/7482d9f889454894b6d93c0e38d3faa693384939/pkgs/servers/kanidm/README.md?plain=1#L35)

The blocker is symbol versioning, `discord_dispatch.node` references `OPENSSL_1_1_0` and `OPENSSL_1_1_1` tagged symbols, openssl 3 only exports `OPENSSL_3.0.0`, and the dynamic linker enforces version-tag matching strictly so anything that swaps in a newer openssl dies at first dlopen with `version 'OPENSSL_1_1_0' not found`
```
$ readelf -W --dyn-syms discord_dispatch.node | grep -oE 'OPENSSL_[0-9_]+' | sort -u
OPENSSL_1_1_0
OPENSSL_1_1_1

$ readelf -V $(nix eval --raw nixpkgs#openssl_3.out)/lib/libssl.so.3 | grep Name:
  Name: libssl.so.3
  Name: OPENSSL_3.0.0
```
That one fact rules out every "swap to a non-insecure openssl" trick I found:

- `patchelf --replace-needed libssl.so.1.1 libssl.so` (jetbrains and hadoop do this at https://github.com/NixOS/nixpkgs/blob/7482d9f889454894b6d93c0e38d3faa693384939/pkgs/applications/editors/jetbrains/default.nix#L65 and https://github.com/NixOS/nixpkgs/blob/7482d9f889454894b6d93c0e38d3faa693384939/pkgs/applications/networking/cluster/hadoop/default.nix#L119), they get away with it because the affected libs are open-source ones (cpython `_ssl.so`, libhdfs) that fall on the survived c-api surface
- Symlinking openssl 3 .so as `libssl.so.1.1` (citrix style at https://github.com/NixOS/nixpkgs/blob/7482d9f889454894b6d93c0e38d3faa693384939/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L98), the symbol-version check fires before the soname lookup matters
- `buildFHSEnv` / steam-run wrapper, still has to source openssl 1.1 from somewhere

The other angle is overriding `openssl_1_1` to clear `meta.knownVulnerabilities` (resholve does this at https://github.com/NixOS/nixpkgs/blob/7482d9f889454894b6d93c0e38d3faa693384939/pkgs/development/misc/resholve/default.nix#L8), which would silence the warning since `check-meta.nix` only inspects the package being built

But the comment right next to resholve's override justifies it as "this is safe since we will only use `resholve` at build time", ours runs at runtime in the tls path. Felt wrong to silence the marker for code that's actually doing live network crypto, would rather keep the warning loud

Reproducible script for the what I said above:
```
$ cd /tmp && curl -sLO https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.928/discord_dispatch/1/full.distro
$ brotli -d < full.distro | tar xf -
$ readelf -d files/discord_dispatch.node | grep NEEDED
 0x0000000000000001 (NEEDED)             Shared library: [libssl.so.1.1]
 0x0000000000000001 (NEEDED)             Shared library: [libcrypto.so.1.1]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 ...

$ readelf -W --dyn-syms files/discord_dispatch.node | awk '$7=="UND" && /OPENSSL/ {print $8}' | head -5
ASN1_STRING_get0_data@OPENSSL_1_1_0
ASN1_STRING_length@OPENSSL_1_1_0
ASN1_STRING_print@OPENSSL_1_1_0
ASN1_STRING_to_UTF8@OPENSSL_1_1_0
ASN1_STRING_type@OPENSSL_1_1_0
```
If anyone sees an angle I missed please tell me, but from the symbol-version evidence the only real fix is upstream relinking against openssl 3
