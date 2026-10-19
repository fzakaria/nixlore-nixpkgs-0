From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Mon, 19 Oct 2026 22:36:49 +0000
Message-ID: <574002.rc4319572610@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4319572610
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
> @@ -30,55 +48,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    swift-corelibs-foundation
> +    swift-corelibs-libdispatch
> +    swift-foundation
> +    swift-foundation-icu
> +  ];
> 
>    # Tests crash with `*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated`
>    doCheck = false; # !stdenv.hostPlatform.isDarwin;

I guess that's why we get:
```
> ./result/bin/sourcekit-lsp --help
dyld[58943]: Library not loaded: @rpath/libCLMDB.dylib
  Referenced from: <16A22525-8462-346F-B548-9456979F28DA> /nix/store/km7s179z4m97gf3dc2sk3gg2r1gqdd37-indexstore-db-6.4.0/lib/libIndexStoreDB.dylib
  Reason: tried: '/usr/lib/swift/libCLMDB.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libCLMDB.dylib' (no such file), '/usr/lib/swift/libCLMDB.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libCLMDB.dylib' (no such file), '/usr/lib/swift/libCLMDB.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libCLMDB.dylib' (no such file)
zsh: abort      ./result/bin/sourcekit-lsp --help
```
Linux is also borked but in a different way.
```
error while loading shared libraries: libArgumentParser.so:
cannot open shared object file: No such file or directory
```
Maybe worth having a cheap "test" that would execute the binary and confirm it doesn't crash?
