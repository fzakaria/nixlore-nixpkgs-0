From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Mon, 01 Sep 2025 16:52:58 +0000
Message-ID: <435249.rc2314350112@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2314350112
X-GitHub-Login: RossSmyth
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

Should just add the `writableTmpDirAsHomeHook` to `nativeCheckInputs`
