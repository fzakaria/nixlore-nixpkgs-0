From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Mon, 01 Sep 2025 17:45:03 +0000
Message-ID: <435249.rc2314406315@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314350112@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314350112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2314406315
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -114,13 +98,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  doCheck = embedSamurai;
>  
>    checkPhase = ''
>      runHook preCheck
>  
> -    ./stage-3/muon -C stage-3 test
> +    # test "common/220 fs module" tries to access "$HOME"
> +    HOME=$(mktemp -d) stage-3/muon -C stage-3 test -d dots -S

Haven't run into this one before; good to know, thanks :slightly_smiling_face:
