From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Fri, 15 Aug 2025 14:19:13 +0000
Message-ID: <429745.c3191615872@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3191615872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it should be necessary to do any of this `llvmPackages` or `llvmSharedFor` stuff at all. Why wouldn't `llvmPackages` just work, even in `pkgsLLVM`?

I get the strong impression that there is something buggy with how the toolchain is wired up in `pkgsLLVM` that is creating the perceived need for all these ad-hoc unexplained workarounds for it across the tree. I know Darwin is a different case to `pkgsLLVM` in many ways, e.g. around the unwinder library and soon libc++, but it's similar enough that the fact that we don't need any of it there makes me strongly suspect the problem here is not with LLVM or Rust. (Though I wouldn't be surprised if there is a still a degree of "Linux = GCC" confusion in Rust's build system, but e.g. Chimera Linux uses an LLVM toolchain and has [none of this stuff](https://github.com/chimera-linux/cports/blob/21f425c87706d3567e72af8bc5a6dce3a6f03493/main/rust/template.py) (other than perhaps [this patch](https://github.com/chimera-linux/cports/blob/21f425c87706d3567e72af8bc5a6dce3a6f03493/main/rust/patches/0005-get-rid-of-wrong-linkage.patch), but it seems to relate more to Musl).)

I am worried about adding to these hacks if we can't explain them, because when we start to move these yo principled toolchain conditions they will start to apply to Darwin and we will need to explain what they are actually conditioning on. I think there needs to be more work put into figuring out what the underlying problem with `pkgsLLVM` is before we extend workarounds that we already have no explanation for. I know there's at least one known issue there with the broken `libgcc_s.so`. If we're going to move our toolchain bootstrap and checks to be more granular and consistent then overriding stuff at random until it happens to build isn't the right approach.
