From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Thu, 19 Feb 2026 19:42:06 +0000
Message-ID: <485097.rc2829809403@nixpkgs.nixlore.dev>
In-Reply-To: <485097.rc2751400430@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.rc2751400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2829809403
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

The flag was refactored and the upstream CI now builds with LTO both on linux and windows so I will enable it once 0.2.0 is released.
