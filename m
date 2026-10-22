From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libepoxy: enable strictDeps, enable structuredAttrs
Date: Thu, 22 Oct 2026 07:15:19 +0000
Message-ID: <576334.r5610507871@nixpkgs.nixlore.dev>
In-Reply-To: <576334@nixpkgs.nixlore.dev>
References: <576334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576334#pullrequestreview-5610507871
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed output.
```console
--- /nix/store/p6dmcbyl50948662sq890rfbs0d9ds5i-libepoxy-1.5.10
+++ ./results/libepoxy-x86_64-linux
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│ -  Size: 6            Blocks: 0          IO Block: 4096   directory
│ -Device: 0,41 Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ +  Size: 59           Blocks: 0          IO Block: 4096   symbolic link
│ +Device: 0,37 Access: (0777/lrwxrwxrwx)  Uid: ( 1000/    user)   Gid: (  100/   users)
│  
│ -Modify: 1970-01-01 00:00:01.000000000 +0000
│ +Modify: 2026-10-22 07:08:55.397970337 +0000
│   --- /nix/store/p6dmcbyl50948662sq890rfbs0d9ds5i-libepoxy-1.5.10/lib
├── +++ ./results/libepoxy-x86_64-linux/lib
│ │   --- /nix/store/p6dmcbyl50948662sq890rfbs0d9ds5i-libepoxy-1.5.10/lib/libepoxy.so.0.0.0
│ ├── +++ ./results/libepoxy-x86_64-linux/lib/libepoxy.so.0.0.0
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -7387,15 +7387,15 @@
│ │ │  #%#;#L#|#
│ │ │  $-$F$^$u$
│ │ │  %*%8%M%g%y%
│ │ │  &)&<&R&f&x&
│ │ │  No provider of %s found.  Requires one of:
│ │ │      No known providers.  This is likely a bug in libepoxy code generation
│ │ │  Unable to interpret GL_VERSION string: %s
│ │ │ +/nix/store/wwfxbskbriy9w5cyabx4z2sdak6n6jvs-libglvnd-1.7.0/lib
│ │ │ -/nix/store/ww5pckflswny9whz04k06xh233jbg5kl-libglvnd-1.7.0/lib
│ │ │  Error prefixing library pathname
│ │ │  Attempting to dlopen() while in the dynamic linker.
│ │ │  0 && "Couldn't find current GLX or EGL context.\n"
│ │ │  Couldn't open %s: %s
│ │ │  %s() not found: %s
│ │ │  libGLX.so.1
│ │ │  libGL.so.1
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -7709,17 +7709,17 @@
│ │ │    0x000ec1a0 76696465 72732e20 20546869 73206973 viders.  This is
│ │ │    0x000ec1b0 206c696b 656c7920 61206275 6720696e  likely a bug in
│ │ │    0x000ec1c0 206c6962 65706f78 7920636f 64652067  libepoxy code g
│ │ │    0x000ec1d0 656e6572 6174696f 6e0a0000 00000000 eneration.......
│ │ │    0x000ec1e0 556e6162 6c652074 6f20696e 74657270 Unable to interp
│ │ │    0x000ec1f0 72657420 474c5f56 45525349 4f4e2073 ret GL_VERSION s
│ │ │    0x000ec200 7472696e 673a2025 730a0000 00000000 tring: %s.......
│ │ │ +  0x000ec210 2f6e6978 2f73746f 72652f77 77667862 /nix/store/wwfxb
│ │ │ +  0x000ec220 736b6272 69793977 35637961 6278347a skbriy9w5cyabx4z
│ │ │ +  0x000ec230 32736461 6b366e36 6a76732d 6c696267 2sdak6n6jvs-libg
│ │ │ -  0x000ec210 2f6e6978 2f73746f 72652f77 77357063 /nix/store/ww5pc
│ │ │ -  0x000ec220 6b666c73 776e7939 77687a30 346b3036 kflswny9whz04k06
│ │ │ -  0x000ec230 78683233 336a6267 356b6c2d 6c696267 xh233jbg5kl-libg
│ │ │    0x000ec240 6c766e64 2d312e37 2e302f6c 69620000 lvnd-1.7.0/lib..
│ │ │    0x000ec250 4572726f 72207072 65666978 696e6720 Error prefixing 
│ │ │    0x000ec260 6c696272 61727920 70617468 6e616d65 library pathname
│ │ │    0x000ec270 0a000000 00000000 41747465 6d707469 ........Attempti
│ │ │    0x000ec280 6e672074 6f20646c 6f70656e 28292077 ng to dlopen() w
│ │ │    0x000ec290 68696c65 20696e20 74686520 64796e61 hile in the dyna
│ │ │    0x000ec2a0 6d696320 6c696e6b 65722e0a 00000000 mic linker......
```

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
