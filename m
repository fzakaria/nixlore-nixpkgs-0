From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 02 Jan 2026 09:20:04 +0000
Message-ID: <452306.c3704829346@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3704829346
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While trying this PR out, I ran into the following errors on basic compile commands:
> 
> ```
> flang-21: error: unknown argument: '-mno-omit-leaf-frame-pointer'
> flang-21: error: unknown argument '-idirafter'; did you mean '-Xclang -idirafter'?
> flang-21: error: unknown argument '-fmacro-prefix-map=/nix/store/zmhpzgw2vqj4b95n0xmwny87dny6ngmz-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include'; did you mean '-Xclang -fmacro-prefix-map=/nix/store/zmhpzgw2vqj4b95n0xmwny87dny6ngmz-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include'?
> flang-21: error: unknown argument: '-nostdlibinc'
> ```
> 
> I applied this PR on unstable (`c6245e83d836d0433170a16eb185cefe0572f8b8`). Is this something you have come across? I am happy to share a reproducer if needed.

Thanks for testing! I didn't hit these errors myself. Perhaps I might have bypassed the specific wrapper logic that injects these flags. They shouldn't be passed to flang since its driver currently rejects these options. 
Could you please share the reproducer? That will help me verify the fix and ensure I'm replicating your build environment.
