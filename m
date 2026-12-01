From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-nexus: init at 1.1.4, nixos/matrix-nexus: init module
Date: Tue, 01 Dec 2026 05:07:54 +0000
Message-ID: <589765.rc4749556151@nixpkgs.nixlore.dev>
In-Reply-To: <589765.rc4749539275@nixpkgs.nixlore.dev>
References: <589765@nixpkgs.nixlore.dev> <589765.rc4749539275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589765#discussion_r4749556151
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-nexus/package.nix b/pkgs/by-name/ma/matrix-nexus/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    # flutter build hooks lose PKG_CONFIG_PATH, so we wrap pkg-config to allow access to native
> +    # libraries like libxi and libx11. this was fixed upstream, and is temporary until it makes
> +    # its way to buildFlutterApplication:
> +    # https://github.com/dart-lang/native/commit/18386375888e370851e2f8851a2d7ca84273d6f5
> +    (callPackage ./wrap-pkg-config.nix { })
> +  ];

But, this is all temporary until a Flutter version with `hooks_runner` 2.0.0 is tagged and makes it into nixpkgs anyways.
