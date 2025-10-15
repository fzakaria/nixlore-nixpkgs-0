From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: force CMake compatibility
Date: Wed, 15 Oct 2025 02:53:49 +0000
Message-ID: <450433.rc2430975338@nixpkgs.nixlore.dev>
In-Reply-To: <450433.patch.7681e731c911@nixpkgs.nixlore.dev>
References: <450433@nixpkgs.nixlore.dev> <450433.patch.7681e731c911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450433#discussion_r2430975338
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentoonz/package.nix b/pkgs/by-name/op/opentoonz/package.nix
> @@ -126,6 +127,17 @@ stdenv.mkDerivation {
>  
>    postUnpack = "sourceRoot=$sourceRoot/toonz";
>  
> +  patches = [
> +    # CMake compatibility hotfix.
> +    # Please remove after opentoonz-ver > 1.7.1.1
> +    (fetchpatch2 {
> +      url = "https://github.com/opentoonz/opentoonz/compare/v1.7.1.1...master.patch?full_index=1";

`master` changes once someone pushes a commit, no? I think the hash could be invalidated unless you point this at a specific commit or something stable.
