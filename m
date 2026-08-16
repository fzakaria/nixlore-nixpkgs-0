From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sun, 16 Aug 2026 10:38:17 +0000
Message-ID: <551744.c5307001555@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5307001555
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `$LD_LIBRARY_PATH` is `/etc/sane-libs` (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/sane.nix#L34 )

It seems to be empty :/

```console
$ echo $LD_LIBRARY_PATH

```

> * `/etc/sane-libs` contains `libsane-airscan.so.1`

```console
/etc/sane-libs $ ll | grep air
0777 lrwxrwxrwx - root :  1 ene  1970 libsane-airscan.so -> /nix/store/zbsc9pr7afg1jylz82a7lp2bvgzdz45q-sane-airscan-0.99.37/lib/sane/libsane-airscan.so
0777 lrwxrwxrwx - root :  1 ene  1970 libsane-airscan.so.1 -> /nix/store/zbsc9pr7afg1jylz82a7lp2bvgzdz45q-sane-airscan-0.99.37/lib/sane/libsane-airscan.so.1
```

>   Also, are you using any overlay mixing stable and unstable ?

I am, this are all the packages I have that point to unstable:

```nix
unstable: {
  inherit (unstable)
    android-tools
    ansible
    cura-appimage
    flutter
    k9s
    lazygit
    opentofu
    pulumi
    satty
    terraform
    vscode
    ;
}
```

The rest are all from stable

> you could also run `file /nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1` and `ldd` on it to see if there's something off.

> file /nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1
/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1: cannot open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1' (No such file or directory)

It does not seem to have it there, but it's present on `/etc/sane-libs` as I wrote on this answer, running the ldd on that one gives this:

```console
 $ ldd /nix/store/zbsc9pr7afg1jylz82a7lp2bvgzdz45q-sane-airscan-0.99.37/lib/sane/libsane-airscan.so.1
	linux-vdso.so.1 (0x0000784e437f3000)
	libm.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6 (0x0000784e4368a000)
	libavahi-common.so.3 => /nix/store/psk0ia2qr2d81yiyzypcmcjs3qqw8r22-avahi-0.8/lib/libavahi-common.so.3 (0x0000784e4367a000)
	libavahi-client.so.3 => /nix/store/psk0ia2qr2d81yiyzypcmcjs3qqw8r22-avahi-0.8/lib/libavahi-client.so.3 (0x0000784e43666000)
	libgnutls.so.30 => /nix/store/18apla7d7s7aln9i1rgv3hbncxg5vvk3-gnutls-3.8.13/lib/libgnutls.so.30 (0x0000784e43200000)
	libjpeg.so.62 => /nix/store/jbjni3554pxm0swsqfxjpm2a63hcs69w-libjpeg-turbo-3.1.4/lib/libjpeg.so.62 (0x0000784e43596000)
	libpng16.so.16 => /nix/store/fsm70im9qaj45gi5sqs12xkqial8rv8m-libpng-apng-1.6.58/lib/libpng16.so.16 (0x0000784e43558000)
	libtiff.so.6 => /nix/store/mh4swcwd5z56phaxq2f83zfw2wrzhm1p-libtiff-4.7.2/lib/libtiff.so.6 (0x0000784e434aa000)
	libxml2.so.16 => /nix/store/dnfwy8l44xfyzlhlwq9qsw45ds2w07pw-libxml2-2.15.3/lib/libxml2.so.16 (0x0000784e430b9000)
	libc.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6 (0x0000784e42e00000)
	/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x0000784e437f5000)
	libssp.so.0 => /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libssp.so.0 (0x0000784e434a3000)
	libdbus-1.so.3 => /nix/store/wbfrqwmz2h80vq5p1mxfm3zzcf4m1ipb-dbus-1.16.2-lib/lib/libdbus-1.so.3 (0x0000784e4305f000)
	libdl.so.2 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libdl.so.2 (0x0000784e4349e000)
	libp11-kit.so.0 => /nix/store/nvxzvrk2a8xi19hc3cs973x1hilkm3am-p11-kit-0.26.2/lib/libp11-kit.so.0 (0x0000784e42c1d000)
	libidn2.so.0 => /nix/store/xidgjdv05b8yz6w6qrhk4mmjxm4l2zjf-libidn2-2.3.8/lib/libidn2.so.0 (0x0000784e4302e000)
	libunistring.so.5 => /nix/store/fp6wnyklwzdncp0nvhdy9d5fnir0mjq5-libunistring-1.4.2/lib/libunistring.so.5 (0x0000784e42a30000)
	libtasn1.so.6 => /nix/store/lf3vm602vx5asqhswrwnz1k4fkfipllk-libtasn1-4.21.0/lib/libtasn1.so.6 (0x0000784e43485000)
	libhogweed.so.6 => /nix/store/g3vas02k5xj3mw2pfmcakcxvj4gfl27b-nettle-3.10.2/lib/libhogweed.so.6 (0x0000784e429e3000)
	libnettle.so.8 => /nix/store/g3vas02k5xj3mw2pfmcakcxvj4gfl27b-nettle-3.10.2/lib/libnettle.so.8 (0x0000784e4298b000)
	libgmp.so.10 => /nix/store/n3blvgxc15cld0s2l0yf9db0647wsp0k-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x0000784e428e1000)
	libz.so.1 => /nix/store/483x61iy35irm4wr2b7dwzihljhp6da2-zlib-1.3.2/lib/libz.so.1 (0x0000784e4300f000)
	libdeflate.so.0 => /nix/store/5lynwaiiil2kppkid5fkng4mrg17lmb5-libdeflate-1.25/lib/libdeflate.so.0 (0x0000784e428c8000)
	libLerc.so.4 => /nix/store/084nds6rjwd9qc4dg6l5ywsmpwlxm1w5-lerc-4.1.1/lib/libLerc.so.4 (0x0000784e42801000)
	liblzma.so.5 => /nix/store/h44xazrvi345rkk4sdc2wwcvnz878gyl-xz-5.8.3/lib/liblzma.so.5 (0x0000784e427cf000)
	libzstd.so.1 => /nix/store/pf3ig6yvaddhlypdzilrsyj1whlbmv1m-zstd-1.5.7/lib/libzstd.so.1 (0x0000784e426fa000)
	libwebp.so.7 => /nix/store/bspzy1kvvmfhrgq3zbbs0dch06rvzhx1-libwebp-1.6.0/lib/libwebp.so.7 (0x0000784e42646000)
	libsharpyuv.so.0 => /nix/store/bspzy1kvvmfhrgq3zbbs0dch06rvzhx1-libwebp-1.6.0/lib/libsharpyuv.so.0 (0x0000784e43477000)
	libsystemd.so.0 => /nix/store/khvakim0jvbmx0imaz2vzigmvckzfknp-systemd-minimal-260.2/lib/libsystemd.so.0 (0x0000784e42400000)
	libffi.so.8 => /nix/store/n12n9j8bikaiy8cvhdwhj3ziz427lycx-libffi-3.7.1/lib/libffi.so.8 (0x0000784e42631000)
	libstdc++.so.6 => /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x0000784e42000000)
	libgcc_s.so.1 => /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x0000784e42604000)
	libpthread.so.0 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libpthread.so.0 (0x0000784e423fb000)
```

---

It seems to me that is pointed to look for libs at `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0` and that one does not have the airscan one, could it be something to do with how it's built?

---

Thanks for all the help.
