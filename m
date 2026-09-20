From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termscp: mark it as linux-only
Date: Sun, 20 Sep 2026 14:41:36 +0000
Message-ID: <565247.rc4057200926@nixpkgs.nixlore.dev>
In-Reply-To: <565247.patch.eca0315200a6@nixpkgs.nixlore.dev>
References: <565247@nixpkgs.nixlore.dev> <565247.patch.eca0315200a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565247#discussion_r4057200926
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
> @@ -37,40 +35,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      "--skip=system::environment::tests::test_system_environment_get_config_dir_err"
>    ]
> +  # Remove this if darwin is no longer supported in the future
>    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
>      "--skip=system::watcher::test::should_poll_file_removed"
>      "--skip=system::watcher::test::should_poll_file_update"
>      "--skip=system::watcher::test::should_poll_nothing"
>    ];

Since darwin is no longer supported maybe we should also remove this hostPlatform.isDarwin optionals?
