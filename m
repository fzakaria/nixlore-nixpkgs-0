From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmod: 31 -> 34.2
Date: Wed, 04 Nov 2026 23:28:23 +0000
Message-ID: <525525.rc4474655098@nixpkgs.nixlore.dev>
In-Reply-To: <525525.patch.28bd649acfc6@nixpkgs.nixlore.dev>
References: <525525@nixpkgs.nixlore.dev> <525525.patch.28bd649acfc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525525#discussion_r4474655098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -53,69 +44,108 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.mesonOption "sysconfdir" "/etc")
> +    (lib.mesonEnable "xz" true)
> +    (lib.mesonEnable "zstd" true)
> +    (lib.mesonEnable "openssl" false)
> +    (lib.mesonOption "modulesdirs" modulesDirs)
> +    (lib.mesonBool "docs" withDevdoc)
> +    (lib.mesonBool "manpages" true)
> +    (lib.mesonBool "build-tests" doCheck)

Please use finalAttrs here
