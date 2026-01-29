From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psc: init at 0.3.2
Date: Thu, 29 Jan 2026 23:57:53 +0000
Message-ID: <481141.rc2744017370@nixpkgs.nixlore.dev>
In-Reply-To: <481141.patch.b4ab48516a01@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev> <481141.patch.b4ab48516a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141#discussion_r2744017370
X-GitHub-Login: Ericson2314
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

@philiptaron Just to make it explicit, the "request", as it were, is for packages to stop forcing us to depend on the kernel build like this, by stopping using `vmlinux.h`.

The principle that is depending on a specific kernel for BPF purposes like this is a *lie*, because no one (certainly not those with*out* NixOS) is going to be religious about remembering to recompiler all their `vmlinux.h`-affected userland software just because their kernel build changed. BPF already has a mechanism to do a runtime check that the data definitions match, and that single line of defense alone is sufficient.

Given that, programs that use `vmlinux.h` should instead just include verbatim the struct definitions they depend on  --- depending on an arbitrary `vmlinux.h` is another like the upstream software would make, because the BPF program is in practice going to make certain assumptions about what the contents of `vmlinux.h` looks like regardless, just as every program does with every header.

If the BPF program instead includes the structs it depends on (probably just a very small part of `vmlinux.h`) then the lying stops: the BPF program is fully explicit about the interfaces it expects from the kernel, and the "CO-RE"--supporting runtime ABI checking will ensure that those assumptions are in fact valid when the rubber meets the road, i.e. the BPF program is loaded into some running kernel.

In https://github.com/systemd/systemd/pull/40482 you can see the systemd developers have yet to see the light, but hopefully that will change, and hopefully the PSC developer(s) can likewise be convinced.

Hope that helps explain things.
