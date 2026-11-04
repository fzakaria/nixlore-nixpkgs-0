From: "mynameisbogdan" <mynameisbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 4.0.18.2971 -> 4.0.19.2979
Date: Wed, 04 Nov 2026 12:56:05 +0000
Message-ID: <546698.rc4467737699@nixpkgs.nixlore.dev>
In-Reply-To: <546698.rc3729277254@nixpkgs.nixlore.dev>
References: <546698@nixpkgs.nixlore.dev> <546698.rc3729277254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546698#discussion_r4467737699
X-GitHub-Login: mynameisbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -39,6 +39,20 @@ let
>          --replace-fail 'IPNetwork' 'Microsoft.AspNetCore.HttpOverrides.IPNetwork'
>      '';
>      patches = lib.optionals (lib.versionOlder version "5.0") [
> +      # Prerequisite for .NET 8 patches, some commits
> +      # touching the same files have to be reverted
> +      (fetchpatch {
> +        name = "revert-ffprobe-bump";
> +        url = "https://github.com/Sonarr/Sonarr/commit/34761ca2162eb45d1f207a097f0d546239665bfa.patch";

The ffprobe revert should not be needed. You can safely remove the package with the static builds, or leave it as is and just remove `ffprobe` from the output directory after build.

As far for the mailkit bump, you're reverting to a vulnerable version. I'm aware of the `System.Text.Encoding.CodePages` conflict, but we had no choice as it was needed too.
