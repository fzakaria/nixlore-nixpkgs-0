From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 5.42.0 -> 5.63.0
Date: Mon, 23 Nov 2026 13:33:09 +0000
Message-ID: <591872.rc4666507691@nixpkgs.nixlore.dev>
In-Reply-To: <591872.rc4666252216@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev> <591872.rc4666252216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872#discussion_r4666507691
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -4,68 +4,74 @@
> [...]
> +  # Loaded at runtime
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf --add-rpath ${
> +      lib.makeLibraryPath [
> +        libGL
> +        libx11
> +      ]
> +    } $out/bin/gcs

Done!
