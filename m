From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Mon, 02 Feb 2026 14:51:20 +0000
Message-ID: <482713.rc2754732105@nixpkgs.nixlore.dev>
In-Reply-To: <482713.patch.36971366b138@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev> <482713.patch.36971366b138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2754732105
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -23,6 +23,24 @@ fixupOutputHooks+=(patchShebangsAuto)
> [...]
> +                --update) update="--update"; shift ;;
> +                --) shift; break ;;
> +                -*|--*) echo "Unknown option $1 supplied to patchShebangs" >&2; return 1 ;;
> +                *) break ;;
> +            esac
> +        done
> +        [[ -z "$mode" ]] && { [[ -n $strictDeps && $1 == "$NIX_STORE"* ]] && mode="--host" || mode="--build"; }
> +        patch-shebangs $mode $update -- "$@"

Are you sure you have to put this logic here and not inside the C code?
