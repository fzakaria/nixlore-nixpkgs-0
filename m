From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Thu, 08 Oct 2026 17:22:31 +0000
Message-ID: <571181.rc4222084235@nixpkgs.nixlore.dev>
In-Reply-To: <571181.rc4213032734@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev> <571181.rc4213032734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#discussion_r4222084235
X-GitHub-Login: emilazy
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

Wonderful, thanks! Dropped this and the conditional kernel configuration.
