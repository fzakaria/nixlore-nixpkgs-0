From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Wed, 22 Oct 2025 09:28:31 +0000
Message-ID: <451649.rc2451177480@nixpkgs.nixlore.dev>
In-Reply-To: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev> <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#discussion_r2451177480
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/${pname}
> +
> +    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/${pname}/
> +
> +    mkdir -p $out/bin

minor nit, but I personally prefer to init the out dirs together before further processing.
