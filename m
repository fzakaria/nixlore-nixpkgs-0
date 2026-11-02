From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lidarr: 3.1.0.4875 -> 3.1.6.5079, clean up, add connor-grady as maintainer
Date: Mon, 02 Nov 2026 18:34:00 +0000
Message-ID: <581035.rc4446241183@nixpkgs.nixlore.dev>
In-Reply-To: <581035.patch.37647911092a@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev> <581035.patch.37647911092a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035#discussion_r4446241183
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -91,16 +77,20 @@ buildDotnetModule {
> [...]
>    dotnetFlags = [
>      "--property:TargetFramework=net8.0"
>      "--property:EnableAnalyzers=false"
> -    "--property:SentryUploadSymbols=false" # Fix Sentry upload failed warnings
>      # Override defaults in src/Directory.Build.props that use current time.
> -    "--property:Copyright=Copyright 2014-2025 lidarr.audio (GNU General Public v3)"
> -    "--property:AssemblyVersion=${version}"
> +    "--property:Copyright=Copyright lidarr.audio (${finalAttrs.meta.license.fullName})"

The comment above does not align with the change made here. Do we still need this flag?
