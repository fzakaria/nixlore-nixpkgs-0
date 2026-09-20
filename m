From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termscp: mark it as linux-only
Date: Sun, 20 Sep 2026 14:42:38 +0000
Message-ID: <565247.rc4057203161@nixpkgs.nixlore.dev>
In-Reply-To: <565247.patch.eca0315200a6@nixpkgs.nixlore.dev>
References: <565247@nixpkgs.nixlore.dev> <565247.patch.eca0315200a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565247#discussion_r4057203161
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
> @@ -37,40 +35,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      "--skip=system::watcher::test::should_poll_file_update"
>      "--skip=system::watcher::test::should_poll_nothing"
>    ];
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  __darwinAllowLocalNetworking = true;

Same for `__darwinAllowLocalNetworking = true;`
