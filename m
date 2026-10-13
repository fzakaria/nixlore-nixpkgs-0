From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: fix static build
Date: Tue, 13 Oct 2026 16:11:10 +0000
Message-ID: <569510.rc4261098880@nixpkgs.nixlore.dev>
In-Reply-To: <569510.rc4244078857@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev> <569510.rc4244078857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510#discussion_r4261098880
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
> @@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # manpage requires building the vendored go-md2man
>    makeFlags = [
>      "bin/conmon"
> -  ];
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isStatic "DISABLE_SYSTEMD=1";

Thanks @booxter and @saschagrunert. Applied both suggestions in d49a3bd88c73c247cfc1fa3ba1c6f49ec15ebacc: `withSystemd = lib.meta.availableOn stdenv.hostPlatform systemdMinimal` now controls both the optional build input and `DISABLE_SYSTEMD=1`, so the flag also covers non-static hosts where systemd is unavailable.

I also reproduced the byte-identical x86_64 static binaries with and without the flag. Local sandboxed fresh builds and subsequent `nix-build --check` rebuilds passed for native x86_64, x86_64 musl-static, and aarch64 musl-static. Native and x86_64 static version checks passed; both static binaries have no ELF interpreter or dynamic section. The aarch64 binary was cross-built and inspected, but not executed on this x86_64 host. The native derivation is unchanged, so the NixOS CRI-O/Podman tests were not rerun. `nixpkgs-review wip` with this diff applied to current master passed with no impacted packages; `nixpkgs-review rev HEAD` was blocked by the shallow checkout's missing merge base.

One correction to the original PR description's validation wording: the static binary has no dynamic dependencies, but the transitive Nix closure includes glibc through host tools referenced by the static GLib development output. The earlier claim of no glibc closure references was too broad.

AI disclosure: TraeCode (GPT-5) assisted with the patch and local validation; Trae (GPT-6) assisted with posting this review reply. I reviewed and approved the contribution before submission.
