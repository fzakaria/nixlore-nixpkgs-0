From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: only expose unit tests in passthru
Date: Tue, 05 May 2026 16:44:44 +0000
Message-ID: <516804.rc3190125458@nixpkgs.nixlore.dev>
In-Reply-To: <516804.rc3188178308@nixpkgs.nixlore.dev>
References: <516804@nixpkgs.nixlore.dev> <516804.rc3188178308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516804#discussion_r3190125458
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
> @@ -153,6 +153,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "fortify3"
>    ];
>  
> +  # don't run checks on hydra as they can end up flakey, could be related to
> +  # doing other builds simultaneously.
> +  # haven't reproduced on local machines but has been seen for

Ah this is an issue I had rebasing. I need to move 159 below 160
