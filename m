From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 12:12:32 +0000
Message-ID: <573917.rc4270579490@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.75888839a143@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.75888839a143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4270579490
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
> @@ -0,0 +1,29 @@
> [...]
> +    done
> +
> +    # Module names do not contain spaces
> +    # shellcheck disable=SC2206,2048
> +    for moduleName in ${pkgConfigModules[*]-}; do
> +      echo -n "checking pkg-config module $moduleName "
> +      moduleVersion="$(@pkgconfig@ --modversion "$moduleName")"
> +      echo "version $moduleVersion"

Pausing in the middle can create unreadable output when you have concurrent builds.
I would prefer avoiding the `-n` here, and instead print across two lines, with the latter e.g. printing `$moduleName version: $moduleVersion`.
