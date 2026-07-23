From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 16:48:30 +0000
Message-ID: <540488.rc3639861387@nixpkgs.nixlore.dev>
In-Reply-To: <540488.rc3639146747@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.rc3639146747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639861387
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -279,35 +327,43 @@ stdenv.mkDerivation {
> [...]
> -    platforms = [
> -      "aarch64-linux"
> -      "x86_64-linux"
> -      "aarch64-darwin"
> -    ];
> -    mainProgram = "brave";
> +    platforms = builtins.attrNames archives;
> +    mainProgram = pname;

`mainProgram` now uses `flavor` directly.
