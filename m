From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Wed, 13 May 2026 19:51:22 +0000
Message-ID: <498806.rc3237038531@nixpkgs.nixlore.dev>
In-Reply-To: <498806.patch.47b6451999e2@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.patch.47b6451999e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3237038531
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> -  (
> -    nameAttrs
> -    // {
> -      inherit nativeBuildInputs;
> +        ${extraInstallCommands}
> +      '';
> +
> +      passAsFile = [ "buildCommand" ];

This will need to be changed at some point to support `structuredAttrs` #205690 as `passAsFile` is not supported when `__structuredAttrs = true`. Can be in a later PR though.
