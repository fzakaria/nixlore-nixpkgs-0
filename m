From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 13:23:50 +0000
Message-ID: <461485.rc2527497072@nixpkgs.nixlore.dev>
In-Reply-To: <461485.rc2526446065@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev> <461485.rc2526446065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485#discussion_r2527497072
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoHash = "sha256-oFuOf7RtV0nRHk0woV11gdqw0mtFskTydC6L/cZf6JE=";
> +
> +  nativeBuildInputs = [
> +    git
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ openssl ];

My intention is just to leave the `git` command executed during runtime to user's `git`, but if it is better to wrap the final binary then I will make the change.

Also the current `build.rs`'s `git` command does nothing, I just added it there so that the build process does not fail.
