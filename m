From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Wed, 30 Sep 2026 11:09:46 +0000
Message-ID: <564606.rc4143899601@nixpkgs.nixlore.dev>
In-Reply-To: <564606.rc4109165304@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev> <564606.rc4109165304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4143899601
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/multi-cc-wrapper.sh b/pkgs/development/compilers/dotnet/multi-cc-wrapper.sh
> @@ -0,0 +1,29 @@
> [...]
> +    --target=*)
> +      prefix="${1#*=}"-
> +      ;;
> +  esac
> +  shift
> +done
> +
> +exec "$prefix$tool" "${args[@]}"

I replaced the `multi-cc` thing with a patch that adds support for `CLR_CC_FOR_BUILD`.
