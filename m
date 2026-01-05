From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: init at 1.0.4
Date: Mon, 05 Jan 2026 14:03:21 +0000
Message-ID: <477142.rc2661604629@nixpkgs.nixlore.dev>
In-Reply-To: <477142.patch.6868ec29ec62@nixpkgs.nixlore.dev>
References: <477142@nixpkgs.nixlore.dev> <477142.patch.6868ec29ec62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477142#discussion_r2661604629
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +    --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'

Are you sure it is impossible to use a cmake flag for this?
