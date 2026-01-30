From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psc: init at 0.3.2
Date: Fri, 30 Jan 2026 06:43:10 +0000
Message-ID: <481141.rc2744869538@nixpkgs.nixlore.dev>
In-Reply-To: <481141.rc2744017370@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev> <481141.rc2744017370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141#discussion_r2744869538
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/psc/default.nix b/pkgs/os-specific/linux/psc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  # eBPF compilation doesn't support -fzero-call-used-regs
> +  hardeningDisable = [ "zerocallusedregs" ];
> +
> +  postPatch = ''
> +    # Generate vmlinux.h from kernel BTF
> +    bpftool btf dump file ${kernel.dev}/vmlinux format c > bpf/vmlinux.h
> +  '';

And to be more precise, yes, my preference is that they explicitly define the types with fields they need, like they do with `struct kernel_cap_struct___old`, but for *everything*.
