From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 10:57:47 +0000
Message-ID: <591713.rc4798873536@nixpkgs.nixlore.dev>
In-Reply-To: <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4798873536
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -105,55 +153,72 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> -  separateDebugInfo = true;
> +  separateDebugInfo = isLinux;
> +
> +  # Ninja rather than Xcode, see the patch.
> +  patches = optional isDarwin ./darwin-ninja.patch;

The information should be listed succinctly here imo. Try and avoid a giant coment within the patch file. JUst summarising what it does here is enough.
