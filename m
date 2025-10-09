From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hackrf, soapyhackrf: fix build for cmake 4
Date: Thu, 09 Oct 2025 21:33:44 +0000
Message-ID: <450306.rc2418009178@nixpkgs.nixlore.dev>
In-Reply-To: <450306.patch.8ac6ff699ffe@nixpkgs.nixlore.dev>
References: <450306@nixpkgs.nixlore.dev> <450306.patch.8ac6ff699ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450306#discussion_r2418009178
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hackrf/package.nix b/pkgs/by-name/ha/hackrf/package.nix
> @@ -29,9 +30,18 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-FRzb+Bt5fQm94d1EDbMv8oUFwD93VZQHFpQpMDe/BAA=";
> +    })
> +  ];
> +
>    cmakeFlags = [
>      "-DUDEV_RULES_GROUP=plugdev"
>      "-DUDEV_RULES_PATH=lib/udev/rules.d"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

I don't think we need this line here, as the patch should already fix the build.
