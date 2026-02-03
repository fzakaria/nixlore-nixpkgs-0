From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: Disable some flakey aarch64 tests
Date: Tue, 03 Feb 2026 13:47:19 +0000
Message-ID: <486554.rc2759178501@nixpkgs.nixlore.dev>
In-Reply-To: <486554.patch.46947ed1deb5@nixpkgs.nixlore.dev>
References: <486554@nixpkgs.nixlore.dev> <486554.patch.46947ed1deb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486554#discussion_r2759178501
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
> @@ -96,6 +96,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=secrets::exec::tests::test_exec_backend::case_2"
>      "--skip=secrets::exec::tests::test_exec_backend_missing_secrets"
>  
> +    # Fails on aarch64-darwin (https://github.com/vectordotdev/vector/issues/23813)

If it fails on aarch64 Darwin should we just conditionally disable it then ?
