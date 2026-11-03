From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Tue, 03 Nov 2026 05:31:38 +0000
Message-ID: <573917.rc4451232130@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4270579490@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4270579490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4451232130
X-GitHub-Login: ethancedwards8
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

Yes! It will fail and print an error. For example:
```
pkg-config module xyz not found
```
