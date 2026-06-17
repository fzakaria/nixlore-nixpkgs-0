From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 17 Jun 2026 21:26:50 +0000
Message-ID: <529980.rc3431571136@nixpkgs.nixlore.dev>
In-Reply-To: <529980.patch.b1e7b3758e8f@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev> <529980.patch.b1e7b3758e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#discussion_r3431571136
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
> @@ -349,11 +336,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -      mkdir -p "$ICAInstDir/usr"
> -      tar -xzf ./linuxx64/linuxx64.cor/Webkit2gtk4.0/webkit2gtk-4.0.tar.gz \
> -        --strip-components=2 \
> -        -C "$ICAInstDir/usr" \
> -        webkit2gtk-4.0-package/usr/lib
> +      # The GCC 11 package line links against libsoup 3 and WebKitGTK 4.1, but
> +      # the tarball still contains the legacy WebKitGTK 4.0 bundle.

🤦
