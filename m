From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 13:53:37 +0000
Message-ID: <445583.rc2375887951@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375887951
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  # check needs nightly, see:
> +  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3322330559
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram  $out/bin/ringboard-egui --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"

Do you happen to know what's up with this? I thought building from source would set a reasonable rpath for the binary, but I can't see it referencing any of these libraries in the result:

```
ldd results/ringboard-x86_64-linux/bin/.ringboard-egui-wrapped
        linux-vdso.so.1 (0x00007f9b4298b000)
        libgcc_s.so.1 => /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007f9b42957000)
        libm.so.6 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libm.so.6 (0x00007f9b41f18000)
        libc.so.6 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6 (0x00007f9b41c00000)
        /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f9b4298d000)
```

Nor can I see any mention of dynamic library loading in the source code either. Are there shenanigans going on in some of the dependencies? If so, maybe you could leave a comment?
