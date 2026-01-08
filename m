From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Thu, 08 Jan 2026 07:33:09 +0000
Message-ID: <473403.rc2671214861@nixpkgs.nixlore.dev>
In-Reply-To: <473403.rc2670127252@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev> <473403.rc2670127252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#discussion_r2671214861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -37,9 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # TODO: stdenv’s setup.sh should be aware of patch directories. It’s very
>    # convenient to keep them in a separate directory but we can defer listing the
>    # directory until derivation realization to avoid unnecessary Nix evaluations.
> -  patches =
> -    lib.filesystem.listFilesRecursive ./patches
> -    ++ lib.optionals stdenv.hostPlatform.isMusl (lib.filesystem.listFilesRecursive ./musl-patches);
> +  patches = lib.filesystem.listFilesRecursive ./patches;

I'd also hope not to have such risks in nixpkgs `lib.*` unless very distinctly marked.
