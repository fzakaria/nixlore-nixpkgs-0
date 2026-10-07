From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Wed, 07 Oct 2026 23:23:22 +0000
Message-ID: <571181.rc4213032734@nixpkgs.nixlore.dev>
In-Reply-To: <571181.patch.c736bb8bdbad@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev> <571181.patch.c736bb8bdbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#discussion_r4213032734
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -538,6 +538,23 @@ lib.makeOverridable (
> [...]
> +      cd "$modules/lib/modules/${modDirVersion}"
> +      ${
> +        if lib.versionAtLeast version "5.15" then
> +          ''
> +            sed 's/$/\.cer/' modules.order | xargs -d'\n' cat > modules.cer
> +            sed 's/$/\.cer/' modules.order | xargs -d'\n' rm
> +          ''
> +        else

The 5.10/5.15 kernels have been been removed so these conditions could be removed. https://github.com/NixOS/nixpkgs/pull/570647
