From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Sun, 30 Aug 2026 21:20:43 +0000
Message-ID: <548899.rc3890566037@nixpkgs.nixlore.dev>
In-Reply-To: <548899.rc3889013359@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.rc3889013359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3890566037
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    cp -r $srcDir/bootstrap $out/bootstrap-static
> +    cp -r $srcDir/storage $out/storage-static
> +
> +    ln -s /run/loops-server/storage $out/storage
> +    ln -s /run/loops-server/storage/app/public $out/public/storage
> +    ln -s /run/loops-server/storage/app/public/videos $out/public/videos
> +    ln -s /run/loops-server/.env $out/.env
> +    ln -s /run/loops-server $out/bootstrap

i suspect everything is hardcoded here. symlinking to /run/loops-server is used to make stateDir configurable which might be more useful for a video hosting app
