From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 4.0.18.2971 -> 4.0.19.2979
Date: Thu, 06 Aug 2026 13:44:05 +0000
Message-ID: <546698.rc3729283749@nixpkgs.nixlore.dev>
In-Reply-To: <546698.rc3729277254@nixpkgs.nixlore.dev>
References: <546698@nixpkgs.nixlore.dev> <546698.rc3729277254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546698#discussion_r3729283749
X-GitHub-Login: niklaskorz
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

Not that it affects nixpkgs, as we don't use their ffmpeg binaries anyway
