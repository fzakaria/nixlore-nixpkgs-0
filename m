From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] censor: init at 0.3.0
Date: Fri, 19 Dec 2025 21:30:23 +0000
Message-ID: <472335.rc2636356740@nixpkgs.nixlore.dev>
In-Reply-To: <472335.patch.87a93ea2d254@nixpkgs.nixlore.dev>
References: <472335@nixpkgs.nixlore.dev> <472335.patch.87a93ea2d254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472335#discussion_r2636356740
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pymupdf
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';

I could be wrong, but these lines (45-49) may be redundant? I'm not sure. Try removing both of them and see if it works...

I think the wrapGAppsHook4 should take care of this
