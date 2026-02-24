From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 16:10:36 +0000
Message-ID: <493629.rc2848132770@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2848132770
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -109,6 +109,12 @@ buildNpmPackage (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    # Create the 'agy' symlink for compatibility with tools expecting that name

Thank you for sharing your configuration. I understand the concern regarding $PATH precedence. However, the current behavior in Nixpkgs for many users is that gemini-cli remains incompatible with IDEs precisely because this link is missing in the system environment.

Users with custom bin paths in their ~/.zshrc already manage their precedence manually. For the vast majority of NixOS users who rely on the package manager to provide a working toolchain, having this alias included ensures the software works as documented upstream without requiring manual hacks in every user's shell profile.

Given that agy is the expected binary name for these integrations, providing it in the derivation follows the principle of making packages 'just work' out of the box.
