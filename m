From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Tue, 02 Sep 2025 17:19:52 +0000
Message-ID: <439229.rc2316713784@nixpkgs.nixlore.dev>
In-Reply-To: <439229.rc2314260465@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.rc2314260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2316713784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
> @@ -57,43 +55,28 @@ in
>  
>  stdenv.mkDerivation {
>    pname = "perf-linux";
> -  inherit (kernel) version src;
> +  inherit (linuxHeaders) version src;

Well, my feeling is that this isn’t rebuilding because of kernel updates per se, but rebuilding because its source tree is colocated with the kernel. It just so happens that exactly whenever there is a new kernel release, there is a new `perf` release – the use of `linux_latest` here is essentially a “macro” rather than a real dependency. Thus, it feels weirder to me to couple it to the UAPI headers package than to `linux_latest`.

Another way to think about it would be: we could have a separate `version` and `src` here that would point to the same place as `linux_latest`, and whenever `linux_latest` is bumped, `perf` would become outdated. I would actually be fine with this, because we could do the update independently if we had any particular reason to, and maybe it would resolve your conceptual objection? But it feels less convenient to me and would probably only practically result in `perf` falling behind for no good reason.
