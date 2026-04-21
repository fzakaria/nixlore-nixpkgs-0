From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Tue, 21 Apr 2026 14:08:52 +0000
Message-ID: <495824.c4289188250@nixpkgs.nixlore.dev>
In-Reply-To: <495824@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#issuecomment-4289188250
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to expose an input to change the LLVM version?
I hit the same issue with LLVM versions. In my case, I was using Rust from [rust-overlay](https://github.com/oxalica/rust-overlay), and the latest nightlies are built with llvm-22. It would be very convenient if I could easily override the LLVM version for my project.
I am thinking of something like the code below.

```nix
{
   ...
  rustc,
  llvmPackagesForLinker ? rustc.llvmPackages,
}:
... use llvmPackagesForLinker for the rest of the implementation ...
```

I would be able to override the package like below:

```nix
bpf-linker.override { llvmPackagesForLinker = pkgs.llvmPackages_22; };
```

The issue I was having can be found here: https://github.com/rust-lang/rust/issues/155580
Thanks!
