From: "bnuuydev" <bnuuydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Wed, 02 Dec 2026 08:28:15 +0000
Message-ID: <596414.c7339494766@nixpkgs.nixlore.dev>
In-Reply-To: <596414@nixpkgs.nixlore.dev>
References: <596414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596414#issuecomment-7339494766
X-GitHub-Login: bnuuydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get some core dumps produced. One stack trace for example:
```
                #0  0x0000000000000000 n/a (n/a + 0x0)
                #1  0x00007ffff7adcf64 _ZN7OpenCSG24ChannelManagerForBatchesC1Ev (libopencsg.so.1 + 0x1af64)
                #2  0x00007ffff7ae5cb8 _ZN7OpenCSG17renderGoldfeatherERKSt6vectorIPNS_9PrimitiveESaIS2_EENS_24DepthComplexityAlgorithmE (libopencsg.so.1 + 0x23cb8)
                #3  0x0000555555ed2353 _ZNK15OpenCSGRenderer4drawEbPKN11ShaderUtils10ShaderInfoE (openscad + 0x97e353)
                #4  0x0000555555ec84fc _ZN6GLView7paintGLEv (openscad + 0x9744fc)
                #5  0x00005555559a329b _Z15prepare_previewR4TreeRK11ViewOptionsR6Camera (openscad + 0x44f29b)
                #6  0x00005555556a97fe _ZN12_GLOBAL__N_19do_exportERK11CommandLineRK15RenderVariables10FileFormatP10SourceFile (openscad + 0x1557fe)
                #7  0x000055555568ff1a _Z13openscad_mainiPPc (openscad + 0x13bf1a)
                #8  0x00007ffff3509391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #9  0x00007ffff35094a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #10 0x00005555556813e5 _start (openscad + 0x12d3e5)
```

another:
```
                #0  0x0000000000000000 n/a (n/a + 0x0)
                #1  0x00007ffff7adcf64 _ZN7OpenCSG24ChannelManagerForBatchesC1Ev (libopencsg.so.1 + 0x1af64)
                #2  0x00007ffff7ae7ca2 _ZN7OpenCSG9renderSCSERKSt6vectorIPNS_9PrimitiveESaIS2_EENS_24DepthComplexityAlgorithmE (libopencsg.so.1 + 0x25ca2)
                #3  0x0000555555ed2353 _ZNK15OpenCSGRenderer4drawEbPKN11ShaderUtils10ShaderInfoE (openscad + 0x97e353)
                #4  0x0000555555ec84fc _ZN6GLView7paintGLEv (openscad + 0x9744fc)
                #5  0x00005555559a329b _Z15prepare_previewR4TreeRK11ViewOptionsR6Camera (openscad + 0x44f29b)
                #6  0x00005555556a97fe _ZN12_GLOBAL__N_19do_exportERK11CommandLineRK15RenderVariables10FileFormatP10SourceFile (openscad + 0x1557fe)
                #7  0x000055555568ff1a _Z13openscad_mainiPPc (openscad + 0x13bf1a)
                #8  0x00007ffff3509391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #9  0x00007ffff35094a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #10 0x00005555556813e5 _start (openscad + 0x12d3e5)
```

Of the ones I checked, they tended to follow a similar form, with some being completely identical. But the obvious commonality is `_ZN7OpenCSG24ChannelManagerForBatchesC1Ev` seemingly calling a null function pointer.

I wouldn't know where to go further with debugging this, but I hope that can help point to what's going wrong.
