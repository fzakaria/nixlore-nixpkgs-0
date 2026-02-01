From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Sun, 01 Feb 2026 21:14:07 +0000
Message-ID: <485097.rc2751966007@nixpkgs.nixlore.dev>
In-Reply-To: <485097.rc2751400430@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.rc2751400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2751966007
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -0,0 +1,229 @@
> [...]
> +    (lib.cmakeBool "ENABLE_QT_TRANSLATION" true)
> +
> +    # We dont want to bother upstream with potentially outdated compat reports
> +    (lib.cmakeBool "YUZU_ENABLE_COMPATIBILITY_REPORTING" false)
> +
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_IDLE" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) {}")
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_RUNNING" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) | {}")
> +  ];

This comment was probably carried over from the original yuzu recipe:

https://github.com/NixOS/nixpkgs/blob/1cba04796fe93e7f657c62f9d1fb9cae9d0dd86e/pkgs/applications/emulators/yuzu/mainline.nix#L104-L105

I've removed it since it was slightly discouraged by the current upstream, see https://git.eden-emu.dev/eden-emu/eden/src/tag/v0.1.0/docs/Options.md#options. I'm fine with enabling it if someone checks that it's still relevant.
