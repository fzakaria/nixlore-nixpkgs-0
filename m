From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 240 -> 248
Date: Mon, 10 Aug 2026 16:20:51 +0000
Message-ID: <547598.rc3751327666@nixpkgs.nixlore.dev>
In-Reply-To: <547598.rc3751237229@nixpkgs.nixlore.dev>
References: <547598@nixpkgs.nixlore.dev> <547598.rc3751237229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547598#discussion_r3751327666
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -967,7 +967,7 @@ in
>    livekit = runTest ./networking/livekit.nix;
>    lix = runTest ./lix.nix;
>    lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
> -  llama-swap = runTest ./web-servers/llama-swap.nix;
> +  llama-swap = handleTest ./web-servers/llama-swap.nix { inherit runTest; };

Ok I just did an import and threw a recurseIntoAttrs to preserve any behavior if someone throws all the tests into `passthru.tests.xyz`

New PR in #551186 because there's 249 out now
