From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: 0.2.12 -> 0.3.1
Date: Mon, 11 May 2026 09:40:44 +0000
Message-ID: <518701.rc3217789161@nixpkgs.nixlore.dev>
In-Reply-To: <518701.rc3217407215@nixpkgs.nixlore.dev>
References: <518701@nixpkgs.nixlore.dev> <518701.rc3217407215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518701#discussion_r3217789161
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -34,6 +39,7 @@ rustPlatform.buildRustPackage (final: {
>    ];
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
> +  __darwinAllowLocalNetworking = true;

These additional tests would fail without allowing local networking:
tirith>     cli::threatdb_cmd::tests::transport_200_returns_manifest_and_caches_body
tirith>     cli::threatdb_cmd::tests::transport_304_with_cached_body_returns_cached_manifest
tirith>     cli::threatdb_cmd::tests::transport_304_without_cache_retries_and_succeeds
tirith>     cli::threatdb_cmd::tests::transport_404_returns_error
tirith>     cli::threatdb_cmd::tests::transport_invalid_json_not_cached
tirith>     cli::threatdb_cmd::tests::transport_sends_user_agent_header
