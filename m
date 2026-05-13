From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Wed, 13 May 2026 22:00:33 +0000
Message-ID: <498806.rc3237705379@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3237038531@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3237038531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3237705379
X-GitHub-Login: uku3lig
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

This was just copied from the implementation of `runCommandWith`, but sounds good to me. I'll open a followup PR once this one gets merged.
