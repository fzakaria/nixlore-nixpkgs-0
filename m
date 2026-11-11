From: "sgmedev" <sgmedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Wed, 11 Nov 2026 08:55:08 +0000
Message-ID: <584193.rc4535850519@nixpkgs.nixlore.dev>
In-Reply-To: <584193.rc4528666280@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.rc4528666280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4535850519
X-GitHub-Login: sgmedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    makeWrapper $out/opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --prefix PATH : ${lib.makeBinPath [ zenity ]} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
> +
> +    substituteInPlace $out/share/applications/Dungeondraft.desktop \
> +      --replace-fail /opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --replace-fail /opt/ $out/opt/
> +  '';

> Use `autopatchelf` in `nativeBuildInputs` instead of using `patchelf` directly.

When I try to use `autopatchelf` the executable ends up segfaulting which is why I manually used `patchelf` and set `LD_LIBRARY_PATH` in the wrapper. From what I can see from gdb, it looks like `ld-linux` isn't able to load the ELF at all (of course assuming I'm reading that right, I'm definitely not an expert in debugging other people's binaries especially with gdb). If you have any other suggestions either on how to debug this further or other ways to patch the ELF please let me know, setting `LD_LIBRARY_PATH` definitely isn't my first choice.

```
(gdb) r
Starting program: /nix/store/lsks9kda86jk17pwxddc5fqwfssp650a-dungeondraft-1.2.0.1/share/dungeondraft/Dungeondraft.x86_64

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7fe5a74 in dl_main () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
(gdb) bt
#0  0x00007ffff7fe5a74 in dl_main () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#1  0x00007ffff7fe2630 in _dl_sysdep_start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fe3ee1 in _dl_start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7fe2be8 in _start () from /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
#4  0x0000000000000001 in ?? ()
#5  0x00007fffffffa035 in ?? ()
#6  0x0000000000000000 in ?? ()
```

I've addressed your other comments that are not related to this. Thanks for taking a look.
