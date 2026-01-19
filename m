From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Mon, 19 Jan 2026 11:31:31 +0000
Message-ID: <481461.rc2704383189@nixpkgs.nixlore.dev>
In-Reply-To: <481461.rc2704220626@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev> <481461.rc2704220626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#discussion_r2704383189
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -34,8 +34,10 @@ let
>      ./gyp-patches-pre-v22-import-sys.patch
>    ];
>  in
> +if npmVersion then
> +  "10.8.2" # version of npm bundled with the upstream archive

It does abort the build on `nodejs_20`, thanks to the `versionCheckHook` in the `npm/package.nix`. Do you think we need more?
