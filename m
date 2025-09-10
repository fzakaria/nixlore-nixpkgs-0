From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix powerpc-linux build
Date: Wed, 10 Sep 2025 16:28:55 +0000
Message-ID: <441813.rc2337289163@nixpkgs.nixlore.dev>
In-Reply-To: <441813.patch.8a08c90c06dd@nixpkgs.nixlore.dev>
References: <441813@nixpkgs.nixlore.dev> <441813.patch.8a08c90c06dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441813#discussion_r2337289163
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -477,6 +477,7 @@ lib.makeOverridable (
>            # Keep some extra files on some arches (powerpc, aarch64)
>            for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
>              if [ -f "$buildRoot/$f" ]; then
> +              mkdir -p "$(dirname $dev/lib/modules/${modDirVersion}/build/$f)"
>                cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f

Could do it in one line with `install -Dm 0444` if you want, but this is fine!
