From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 29.7.0 -> 30.3.0
Date: Mon, 18 May 2026 07:01:11 +0000
Message-ID: <521422.rc3256926137@nixpkgs.nixlore.dev>
In-Reply-To: <521422.patch.6dea6cf62a9a@nixpkgs.nixlore.dev>
References: <521422@nixpkgs.nixlore.dev> <521422.patch.6dea6cf62a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521422#discussion_r3256926137
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
> @@ -47,20 +36,14 @@ buildNimPackage rec {
> [...]
> +  ];
> +
> +  # Nothing should be dynamically linked, as ffmpeg should already link it.
> +  DISABLE_HEVC = "1";
> +  DISABLE_WHISPER = "1";
> +  DISABLE_VPX = "1";
> +  DISABLE_SVTAV1 = "1";
> +  DISABLE_VPL = "1";

If these are used as env-variables, put them inside the `env = { ... }` attrset
