From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psc: init at 0.3.2
Date: Wed, 04 Feb 2026 05:20:19 +0000
Message-ID: <481141.rc2762249563@nixpkgs.nixlore.dev>
In-Reply-To: <481141.rc2744017370@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev> <481141.rc2744017370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141#discussion_r2762249563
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

I missed this last time, but this is what I was talking about wrt "everything" https://github.com/loresuso/psc/issues/1, namely trying to compile the same eBPF program with old `vmlinux.h`
