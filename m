From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Fri, 15 Aug 2025 14:24:22 +0000
Message-ID: <429745.c3191627564@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3191627564
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it should be necessary to do any of this `llvmPackages` or `llvmSharedFor` stuff at all. Why wouldn't `llvmPackages` just work, even in `pkgsLLVM`?

Because when rust is a dependency, it comes from `buildPackages`. When that happens, `llvmPackages` comes from another stage. The problem which made the special `llvmPackages` is because things were linking to libstdc++ instead of libc++. This is because things were being accessed too deep.

I did find an easier solution to the `cc` for one of the overridden dependencies which prompted the first change. However, the libunwind stuff broke since `lib.optional` was used which made libunwind not discoverable.
