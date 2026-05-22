From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Fri, 22 May 2026 13:18:35 +0000
Message-ID: <521756.rc3288631738@nixpkgs.nixlore.dev>
In-Reply-To: <521756.rc3286028551@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.rc3286028551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3288631738
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -45,29 +51,38 @@ rustPlatform.buildRustPackage {
> [...]
> +    desktopToDarwinBundle
>    ];
> 
>    buildInputs = [
> +    shaderc
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      alsa-lib

i don't know enough about the internals to comment precisely, but often tools will use the pre-bundled infrastructure (foundation, soundKit, etc) in the same situation they would pull in an external dep for linux.
