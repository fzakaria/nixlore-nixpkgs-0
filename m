From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rqbit: 9.0.1 -> 9.1.0
Date: Tue, 10 Nov 2026 20:24:20 +0000
Message-ID: <585768.rc4530090342@nixpkgs.nixlore.dev>
In-Reply-To: <585768.patch.85fb5d6030ab@nixpkgs.nixlore.dev>
References: <585768@nixpkgs.nixlore.dev> <585768.patch.85fb5d6030ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585768#discussion_r4530090342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -77,13 +87,7 @@ rustPlatform.buildRustPackage {
> [...]
> -  checkFlags = [
> -    # skip these tests since they require internet access
> -    "--skip=tests::e2e::test_e2e_download_tcp"
> -    "--skip=tests::e2e::test_e2e_download_utp"
> -    "--skip=tests::e2e_stream::test_e2e_stream"
> -    "--skip=upnp_server_adapter::tests::test_browse"
> -  ];
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

This can be automated by adding cacert: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/cacert/setup-hook.sh
