From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.5.2 -> 0.6.0
Date: Sun, 14 Dec 2025 21:13:42 +0000
Message-ID: <470093.rc2617494031@nixpkgs.nixlore.dev>
In-Reply-To: <470093.rc2617210762@nixpkgs.nixlore.dev>
References: <470093@nixpkgs.nixlore.dev> <470093.rc2617210762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470093#discussion_r2617494031
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,6 +112,7 @@ stdenv.mkDerivation rec {
>      "-Dv4l2=true"
>      (lib.mesonEnable "tracing" withTracing)
>      (lib.mesonEnable "qcam" withQcam)
> +    "-Dlibunwind=disabled"

This is what we were effectively doing before, the option was just made explicit now so we have to put this here instead of just compiling without libunwind.

Libunwind has been disabled the entire time we've been packaging libcamera, and I don't see any explanation of why that is, so I'd rather not comment with an uneducated guess here.
