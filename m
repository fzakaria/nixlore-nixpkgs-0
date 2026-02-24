From: "PoshestPoro" <PoshestPoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etterna: fix replay directory
Date: Tue, 24 Feb 2026 01:52:31 +0000
Message-ID: <483528.rc2844026219@nixpkgs.nixlore.dev>
In-Reply-To: <483528.rc2843525388@nixpkgs.nixlore.dev>
References: <483528@nixpkgs.nixlore.dev> <483528.rc2843525388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483528#discussion_r2844026219
X-GitHub-Login: PoshestPoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # https://github.com/etternagame/etterna/pull/1396
>      ./0001-Add-aarch64-linux-support.patch
> +    ./0002-replays-dir-fix.patch

I mean I can try but I don't think so, the way we currently have etterna packaged here isn't an officially supported way of doing so. For etterna, the officially supported way is to have the binary with the user configurable directories and saves. Currently we set some environment variables in the startup script, which should fix this, but it does not as they have stopped officially supporting the binary being separate from the asset and save directories. From what I gathered when I was debugging my issue with replays and talking to the etterna maintainer, they have no interest in upstreaming this as it doesn't effect most users.
