From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: install seccomp policies and pre-compile per-device BPFs
Date: Mon, 11 May 2026 14:34:22 +0000
Message-ID: <517363.rc3219735029@nixpkgs.nixlore.dev>
In-Reply-To: <517363.patch.e1b570694c26@nixpkgs.nixlore.dev>
References: <517363@nixpkgs.nixlore.dev> <517363.patch.e1b570694c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517363#discussion_r3219735029
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
> @@ -63,6 +63,50 @@ rustPlatform.buildRustPackage {
> [...]
> +    if [ ! -f jail/seccomp/x86_64/common_device.policy ]; then
> +      echo "no common_device.policy found under jail/seccomp/x86_64/" >&2
> +      exit 1
> +    fi
> +    for policy in jail/seccomp/*/common_device.policy; do
> +      sed -i \
> +        -e 's~^prctl: arg0 == PR_SET_VMA$~prctl: arg0 == PR_SET_VMA || arg0 == PR_SET_NAME~' \
> +        -e 's~^\(madvise: arg2 ==.*\)$~\1 || arg2 == 102~' \

Shouldn't this be fixed upstream, rather than in Nixpkgs?
