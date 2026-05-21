From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniwm: init at 0.4.7.4
Date: Thu, 21 May 2026 19:34:08 +0000
Message-ID: <515530.rc3283828242@nixpkgs.nixlore.dev>
In-Reply-To: <515530.r4340058207@nixpkgs.nixlore.dev>
References: <515530@nixpkgs.nixlore.dev> <515530.r4340058207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515530#discussion_r3283828242
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ libarchive ];
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications/
> +    # Using bsdtar instead of unzip as unzip breaks .app codesigning.
> +    bsdtar -xf $src -C $out/Applications/

this belongs in `unpackCmd`, not `installPhase`
