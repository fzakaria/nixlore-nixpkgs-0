From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Tue, 30 Jun 2026 00:08:12 +0000
Message-ID: <536419.rc3495391099@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488749481@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488749481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3495391099
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +87,104 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "ADB" withADB)
>      (lib.cmakeBool "PYTHON" withPython)
> +    (lib.cmakeBool "ARCLITE" withArclite)
> +
> +    # Backend setup
> +    (lib.cmakeBool "USESDL" withSDL)
> +    (lib.cmakeBool "TTYX" withTTYX)
> +    (lib.cmakeBool "USEWX" withGUI)

Added under `lib.optionals`, just in case
