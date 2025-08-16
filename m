From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 16 Aug 2025 01:49:29 +0000
Message-ID: <431820.c3193136331@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3193136331
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, stub libraries are mandatory.
> 
> I vaguely remember that one option was for the downstream build to autogenerate them from a DLL, does it not work?

I've never come across that happening in a C or C++ build system



> > I thought stub libraries, like .lib or .dll.a, were optional?
> 
> They are not required in reality, but it is "tradition" I guess you could say that they are required.
> 
> They are not required with MinGW, and for LLVM-based toolchains it requires the frontend to put in some effort. In rustc this is called "raw-dylib". I'm unsure if Clang has this feature.

Does gcc/bintools? LLVM is used for the ucrtAarch64 target, but gcc is used for both mingwW64 and ucrt (which is an x86_64 target). 

> Hmm OK I thought there was a way to load a DLL without an import library and without `LoadLibrary` dynamic loading. If there isn't then....

Clearly, as others have pointed out, there are ways. Which I always figured there were - some sort of symbol table or the like in them. But, at least with C/C++ it does not seem to be a commonly practiced paradigm.

> 
>     * On one hand, I am getting more sympathetic that the location of the DLLs just doesn't matter as much as I thought, as the vast majority of the action at build time will involve import libraries
> 

Indeed. It sounds like even those languages like Rust and Delphi that support reading from raw DLL files do not use it as their only method of generating linkage.

>     * On the other hand, if it really doesn't matter, than not trying to patch any build system and just doing `moveToOutput` to move DLLs around, and then symlink them back, really ought to just work?
> 
> 

It should just work, most of the time. Provided there's no flattening of the original directory structure going on either during the move or during the link back. But also, what benefit does it give? If the motive to move them is to match where tools are expecting them to be, then you needn't move them as the tools expect them in bin. If the motive to move them is just to match Unix expectations, then it doesn't seem to be worth the possible headaches of moving things incorrectly just to match the expectations of the host system when it has mismatches with the target.

> It seems that regardless of where we put the DLLs though, we really do want the import libraries in `dev` not `out`.

Import libraries should definitely be in a dev subpackage if one is being generated and DLLs should probably live in out (whether they're living in $out/bin or $out/lib).
