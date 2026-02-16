From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Mon, 16 Feb 2026 23:36:12 +0000
Message-ID: <487610.rc2814376265@nixpkgs.nixlore.dev>
In-Reply-To: <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev> <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#discussion_r2814376265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # The GenerateGitVersion target normally runs git commands to get commit count and hash
> +    # We need to patch all *Mono.csproj files that have this target
> +    for file in Source/Core/BuilderMono.csproj Source/Plugins/BuilderModes/BuilderModesMono.csproj; do
> +      sed -i 's|<Exec Command="git rev-list --count HEAD"[^>]*>||g' "$file"
> +      sed -i 's|<Output TaskParameter="ConsoleOutput" PropertyName="GitCommitCount" />||g' "$file"
> +      sed -i 's|<Exec Command="git rev-parse --short=7 HEAD"[^>]*>||g' "$file"
> +      sed -i 's|<Output TaskParameter="ConsoleOutput" PropertyName="GitCommitHash" />||g' "$file"
> +      sed -i 's|</Exec>||g' "$file"

Please use subsituteInPlace or a patch file ot make this more maintainable.
