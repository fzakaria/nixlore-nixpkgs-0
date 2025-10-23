From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 11:49:29 +0000
Message-ID: <454837.rc2454858798@nixpkgs.nixlore.dev>
In-Reply-To: <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2454858798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -92,6 +106,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      sed -e '/Sparkle\.framework/d' -i src/MacVim/MacVim.xcodeproj/project.pbxproj
> +  ''
> +  # Xcode 26.0 sets *_DEPLOYMENT_TARGET env vars for all platforms in shell script build phases.
> +  # This breaks invocations of clang in those phases, as they target the wrong platform.
> +  # Note: The shell script build phase in question uses /bin/zsh.
> +  + ''
> +    substituteInPlace src/MacVim/MacVim.xcodeproj/project.pbxproj \
> +      --replace-fail 'make \' $'for x in ''${(k)parameters}; do if [[ $x = *_DEPLOYMENT_TARGET ]]; then [[ $x = MACOSX_DEPLOYMENT_TARGET ]] || unset $x; fi; done\nmake \\'

At some point I would recommend doing a patch instead 😅
