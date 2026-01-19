From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Mon, 19 Jan 2026 10:45:50 +0000
Message-ID: <481461.rc2704220626@nixpkgs.nixlore.dev>
In-Reply-To: <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev> <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#discussion_r2704220626
X-GitHub-Login: SuperSandro2000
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

I think we should abort the build if that version does not match. Can we grep for it and fail if it mismatches like https://github.com/NixOS/nixpkgs/blob/9005569be260730cdc86466c2ec9f34c6df98fa8/pkgs/by-name/bi/bitwarden-desktop/package.nix#L129-L132
