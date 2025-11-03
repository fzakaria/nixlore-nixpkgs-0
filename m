From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.3
Date: Mon, 03 Nov 2025 13:16:52 +0000
Message-ID: <457421.rc2486457541@nixpkgs.nixlore.dev>
In-Reply-To: <457421.patch.04e90c5d8d5c@nixpkgs.nixlore.dev>
References: <457421@nixpkgs.nixlore.dev> <457421.patch.04e90c5d8d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457421#discussion_r2486457541
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
> @@ -95,10 +95,9 @@ rustPlatform.buildRustPackage {
>    checkFlags = [
>      "--skip=handler::http::router::tests::test_get_proxy_routes"
>      "--skip=tests::e2e_test"
> -    # test_export_operator unit test panics when run on the 0.14.7 release
> -    # see this issue for more details : https://github.com/NixOS/nixpkgs/issues/447106
> -    "--skip=tests::test_export_operator"
> -    "--skip=service::organization::tests::test_organization"
> +    "--test-threads=1"

Can we just add a comment an the pr link just to make it clear why we are adding this ?
