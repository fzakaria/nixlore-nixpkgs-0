From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: fix cross-compiled builds
Date: Tue, 21 Oct 2025 14:35:54 +0000
Message-ID: <453917.rc2448595600@nixpkgs.nixlore.dev>
In-Reply-To: <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
References: <453917@nixpkgs.nixlore.dev> <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453917#discussion_r2448595600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
> @@ -56,6 +60,12 @@ python3.pkgs.buildPythonApplication rec {
>      yelp-tools
>      itstool
>      gobject-introspection
> +  ]
> +  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

Is there any harm adding those all the time to make the builds more similar between native and cross?
