From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 15:25:09 +0000
Message-ID: <493629.rc2847842192@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2847842192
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

I have performed a search across all Nixpkgs attributes for any potential collisions. The only results containing the string 'agy' are:

```
texlivePackages.datetime2-magyar
texlivePackages.glossaries-magyar
wagyu
```
None of these packages provides a binary named agy. The first two are LaTeX style files, and wagyu is a geometry library.

This confirms that adding the agy symlink to gemini-cli poses zero risk of naming collisions in the current ecosystem. Given that upstream explicitly recommends this alias for IDE integration (as seen in the linked issue), providing it in the derivation is the most robust way to ensure the package works as intended on NixOS."
