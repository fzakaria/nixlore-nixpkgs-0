From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vikunja{,-desktop}: use pnpm fetcherVersion 3
Date: Wed, 25 Mar 2026 16:43:49 +0000
Message-ID: <503426.rc2989592668@nixpkgs.nixlore.dev>
In-Reply-To: <503426.patch.6a5e79847605@nixpkgs.nixlore.dev>
References: <503426@nixpkgs.nixlore.dev> <503426.patch.6a5e79847605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503426#discussion_r2989592668
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -29,19 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>    inherit version src;
>  
>    sourceRoot = "${finalAttrs.src.name}/desktop";
> -  pnpmInstallFlags = [ "--shamefully-hoist" ];

I assume this was added because it fixed a build failure. Without this, it builds and the GUI opens.
If it's still needed a comment would be nice. If requested, I'm  happy to remove this change since it's likely not related to the pnpm hash changes, it just sounded like a hack that is no longer needed.
