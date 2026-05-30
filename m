From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Sat, 30 May 2026 00:35:50 +0000
Message-ID: <503377.rc3327634087@nixpkgs.nixlore.dev>
In-Reply-To: <503377.patch.aac10d3941fb@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.patch.aac10d3941fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3327634087
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-thumbnailer/tests.nix b/pkgs/by-name/gl/glycin-thumbnailer/tests.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # Fix incorrectly detected MIME types
> +  preBuild = ''
> +    export XDG_DATA_DIRS=${shared-mime-info}/share:$XDG_DATA_DIRS
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild

I don't think we need a dedicated preBuild here?
