From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psc: init at 0.3.2
Date: Fri, 30 Jan 2026 06:41:34 +0000
Message-ID: <481141.rc2744865311@nixpkgs.nixlore.dev>
In-Reply-To: <481141.rc2744017370@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev> <481141.rc2744017370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141#discussion_r2744865311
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

Oh hey, this one has a real case of kernel internal type incompatibility and fix (specifically, add support for older kernels), requiring the user to define the type they need anyway https://github.com/loresuso/psc/commit/2ec2889d920953f8fd7ff78c908e3611b2104cb5
