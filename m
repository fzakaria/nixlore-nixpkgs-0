From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Tue, 10 Mar 2026 10:24:48 +0000
Message-ID: <498497.rc2910763191@nixpkgs.nixlore.dev>
In-Reply-To: <498497.rc2910682678@nixpkgs.nixlore.dev>
References: <498497@nixpkgs.nixlore.dev> <498497.rc2910682678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498497#discussion_r2910763191
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    "-DWITH_SYSTEM_LIBRAW=\"ON\""
> +    "-DWITH_JXL=\"ON\""
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
> +  ];
> +
> +  CMAKE_CXX_FLAGS = toString [

adapted the PR to newest package from master
