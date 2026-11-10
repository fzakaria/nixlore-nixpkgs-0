From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.13 -> 1.3.14
Date: Tue, 10 Nov 2026 02:55:41 +0000
Message-ID: <585709.rc4520621857@nixpkgs.nixlore.dev>
In-Reply-To: <585709.rc4520594886@nixpkgs.nixlore.dev>
References: <585709@nixpkgs.nixlore.dev> <585709.rc4520594886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585709#discussion_r4520621857
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
> @@ -22,17 +20,15 @@ buildDotnetModule (finalAttrs: {
> [...]
> -
> +  # Build in .NET 10 LTS. Remove when addressed upstream.
>    postPatch = ''
> -    # Let appimages be executable
> -    substituteInPlace Knossos.NET/Classes/KnUtils.cs \
> -      --replace-fail "\"/bin/bash\"" "\"${lib.getExe bash}\"" \
> -      --replace-fail "\"chmod -R " "\"${lib.getExe' coreutils "chmod"} -R " \
> -      --replace-fail "\"chmod {permissions}" "\"${lib.getExe' coreutils "chmod"} {permissions}"

It was fixed upstream: https://github.com/KnossosNET/Knossos.NET/commit/de2085a49f2f7e6458d1aff5363b73133cca8211
