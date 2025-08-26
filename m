From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Tue, 26 Aug 2025 16:11:11 +0000
Message-ID: <437169.rc2301489110@nixpkgs.nixlore.dev>
In-Reply-To: <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.patch.fc17b15c108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2301489110
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -47,7 +47,6 @@ rustPlatform.buildRustPackage {
>        "-C link-args=-lelf"
>        "-C link-args=-lz"
>        "-C link-args=-lzstd"
> -      "-L ${scx.cscheds.dev}/libbpf/src"

I removed this because `scx_p2dq` crashes with the following warn:
```
[WARN] libbpf: prog 'scx_bitmap_from_bpf': relo #22: insn #8 (LDX/ST/STX) accesses field incorrectly. Make sure you are accessing pointers, unsigned integers, or fields of matching type and size.
```

I'm not sure if this is the correct thing to do, but it doesn't seem to break anything.
