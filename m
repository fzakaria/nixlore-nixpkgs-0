From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.92.0 -> 0.111.0
Date: Sun, 08 Mar 2026 13:52:59 +0000
Message-ID: <497713.rc2901870421@nixpkgs.nixlore.dev>
In-Reply-To: <497713.patch.2f022e6d9ed7@nixpkgs.nixlore.dev>
References: <497713@nixpkgs.nixlore.dev> <497713.patch.2f022e6d9ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497713#discussion_r2901870421
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -59,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          "-Wno-error=character-conversion"
>        ]
>      );
> +    CARGO_PROFILE_RELEASE_LTO = "thin"; # fat lto uses way more ram at build time for no noticeable benefit.
> +    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "8";

Only 7 other packages in Nixpkgs set these flags and they set those all to `fat` and `1` respectively. Recommend removing these lines.
