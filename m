From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] censor: init at 0.3.0
Date: Sat, 20 Dec 2025 08:36:50 +0000
Message-ID: <472335.rc2636939679@nixpkgs.nixlore.dev>
In-Reply-To: <472335.rc2636356740@nixpkgs.nixlore.dev>
References: <472335@nixpkgs.nixlore.dev> <472335.rc2636356740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472335#discussion_r2636939679
X-GitHub-Login: ghost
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

`buildPythonApplication` wraps the bin file by default. This is to avoid double wrapping.
