From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph, gephgui-wry: support aarch64 and darwin
Date: Tue, 19 May 2026 00:29:06 +0000
Message-ID: <518718.rc3262968101@nixpkgs.nixlore.dev>
In-Reply-To: <518718.patch.4fb22c47351a@nixpkgs.nixlore.dev>
References: <518718@nixpkgs.nixlore.dev> <518718.patch.4fb22c47351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518718#discussion_r3262968101
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -74,9 +81,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=tests::test_blind_sign"
>      "--skip=tests::test_generate_secret_key"
>      "--skip=tests::ping_pong"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    "--skip=tests::test_successful_ping"
> +    "--skip=tests::test_failed_ping"

Add a comment here on why these are disabled.
