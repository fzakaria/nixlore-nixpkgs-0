From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ebpf-exporter: 2.4.2 -> 2.5.1
Date: Fri, 03 Oct 2025 12:08:49 +0000
Message-ID: <447992.rc2401691375@nixpkgs.nixlore.dev>
In-Reply-To: <447992.rc2399281824@nixpkgs.nixlore.dev>
References: <447992@nixpkgs.nixlore.dev> <447992.rc2399281824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447992#discussion_r2401691375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -1,82 +1,90 @@
> [...]
> -      mv examples/*.o examples/*.yaml $out/examples
> -    '';
> +  # Tests fail on trying to access cgroups.
> +  doCheck = false;
>  
> -    passthru.tests = { inherit (nixosTests.prometheus-exporters) ebpf; };
> +  # Don't try to shrink BPF object files
> +  dontFixup = true;

I'd rather have the warnings than disable the fixupPhase. That phase does more stuff, some of which might apply here.
