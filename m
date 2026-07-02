From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Thu, 02 Jul 2026 04:26:55 +0000
Message-ID: <537416.rc3510465080@nixpkgs.nixlore.dev>
In-Reply-To: <537416.rc3509908990@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev> <537416.rc3509908990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#discussion_r3510465080
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
> @@ -57,6 +57,8 @@ buildGoModule (finalAttrs: {
>      "-X github.com/larksuite/cli/internal/build.Date=2026-06-01"
>    ];
>  
> +  passthru.updateScript = ./update.sh;

The standard gitUpdater cannot be used here because this package has a special requirement beyond a single src:
The upstream build requires meta_data.json — without it the built binary has broken functionality.
This JSON is fetched from https://open.feishu.cn/api/tools/open/api_definition , but the hash of the response changes on every request (the API regenerates it dynamically). To keep the build reproducible, I have to pin it via web.archive.org and store a fixed hash.
So the update script needs to update both src (GitHub) and the fetchurl in postPatch (web.archive.org) simultaneously. Neither gitUpdater can handle this second fetch source, which is why a custom script is necessary.
