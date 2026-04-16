From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add remaining tests to passthru.tests
Date: Thu, 16 Apr 2026 22:25:38 +0000
Message-ID: <510699.rc3096725481@nixpkgs.nixlore.dev>
In-Reply-To: <510699.patch.df17d7a14942@nixpkgs.nixlore.dev>
References: <510699@nixpkgs.nixlore.dev> <510699.patch.df17d7a14942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510699#discussion_r3096725481
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -68,7 +68,16 @@ buildPythonApplication {
>    ];
>  
>    passthru.tests = {
> -    inherit (nixosTests.nixos-test-driver) driver-timeout;
> +    # containers test not included because it requires extra nix features
> +    inherit (nixosTests.nixos-test-driver)

Maybe `removeAttrs` would be less prone to bitrot
