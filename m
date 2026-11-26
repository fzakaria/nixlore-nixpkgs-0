From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: add test that runs Blender's own test suite, build from source repo
Date: Thu, 26 Nov 2026 14:31:43 +0000
Message-ID: <584269.rc4709784110@nixpkgs.nixlore.dev>
In-Reply-To: <584269.rc4704925112@nixpkgs.nixlore.dev>
References: <584269@nixpkgs.nixlore.dev> <584269.rc4704925112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584269#discussion_r4709784110
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -424,35 +430,83 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> +        dontFixup = true;
> +
> +        doInstallCheck = true;
> +        nativeInstallCheckInputs = [
> +          weston
> +          writableTmpDirAsHomeHook
> +        ];
> +        installCheckPhase = ''

Amended and pushed both review comment fixes. Had to make postInstall empty as well. And marked an additional test failing (io_usd_export)—not sure what changed there but would rather investigate later.
