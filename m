From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Sun, 30 Aug 2026 09:40:13 +0000
Message-ID: <548899.rc3889013359@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3889013359
X-GitHub-Login: sempiternal-aurora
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

Really not liking these again. Can we replace them in the code with proper environment variables and then set them in the service module?
