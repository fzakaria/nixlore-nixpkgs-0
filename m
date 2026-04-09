From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commitlint: 20.5.0 -> 20.5.1; adopt
Date: Thu, 09 Apr 2026 13:57:05 +0000
Message-ID: <508308.rc3058337425@nixpkgs.nixlore.dev>
In-Reply-To: <508308.patch.69105bc83b40@nixpkgs.nixlore.dev>
References: <508308@nixpkgs.nixlore.dev> <508308.patch.69105bc83b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508308#discussion_r3058337425
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
> @@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeInstallCheckInputs = [
>      versionCheckHook
>    ];
> -  doInstallCheck = true;
> +  doInstallCheck = false; # v20.5.1's --version command does not return the correct value; it can be re-enabled in a future version bump.

This is the sort of thing that you need to patch out - rather than a end-user being potentially confused with what they think is installed doesn't match what's in `--version.`
