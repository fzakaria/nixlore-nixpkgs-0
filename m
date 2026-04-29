From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Wed, 29 Apr 2026 00:32:18 +0000
Message-ID: <498518.rc3157996704@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc2997884724@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc2997884724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3157996704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "raphael-xiv"
> +    "--package"
> +    "raphael-cli"
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.runtimeDependencies}" \
> +      "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"

> Why not reuse it, if it's already something that needs to be defined?

Same reason why we drop using pname in string replacements: Just because the strings match does not mean the logically depend on each other and with finalAttrs it becomes quite often that things can be changed unwanted and then things break. The binary being compiled here is not being renamed when mainProgram changes, so depending on it is logically wrong.

Using $out is just shorter, it is the same value behind the back.
