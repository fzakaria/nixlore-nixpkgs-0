From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 30 Jan 2026 21:57:00 +0000
Message-ID: <482846.rc2748126498@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2748126498
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    (lib.cmakeBool "CITRON_ENABLE_COMPATIBILITY_REPORTING" false)
> +    (lib.cmakeBool "CITRON_USE_AUTO_UPDATER" false)
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_IDLE" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) {}")
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_RUNNING" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) | {}")
> +  ]
> +  ++ lib.optionals withOptimisation [
> +    (lib.cmakeFeature "CMAKE_C_FLAGS" "-march=x86-64-v3")
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-march=x86-64-v3")

This is a less flexible version of [build flags](https://wiki.nixos.org/wiki/Build_flags), I'd delete it. 
```suggestion
```
