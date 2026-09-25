From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 25 Sep 2026 22:35:29 +0000
Message-ID: <564606.rc4109165304@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4109165304
X-GitHub-Login: JamieMagee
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

After fixing the LTTng dependency, native .NET 11 Darwin builds would still fail here: `--target arm64-apple-macos14.0` selects `arm64-apple-macos14.0-cc` which doesn't exist. macOS deployment targets need to keep using the native compiler.
