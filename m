From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 10:50:16 +0000
Message-ID: <590279.rc4627615640@nixpkgs.nixlore.dev>
In-Reply-To: <590279.patch.7df29f2aa0b3@nixpkgs.nixlore.dev>
References: <590279@nixpkgs.nixlore.dev> <590279.patch.7df29f2aa0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590279#discussion_r4627615640
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -77,21 +79,25 @@ let
> [...]
> +  inherit (builtins) isNull;
> +
>    inherit (release-lib.lib.attrsets) unionOfDisjoint;
>  
> -  onSupported = x: map (system: x.${system}) supportedSystems;
> -  onSupportedLinux = x: map (system: x.${system}) (filter (hasSuffix "-linux") supportedSystems);
> -  onSupportedDarwin = x: map (system: x.${system}) (filter (hasSuffix "-darwin") supportedSystems);
> +  prefixJob = x: "${if isNull jobsetPrefix then "" else "${jobsetPrefix}."}${x}";

@vcunat 
> Yes, but note #555622 (comment)

That's what this is for.
