From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 15:01:46 +0000
Message-ID: <540488.rc3639146747@nixpkgs.nixlore.dev>
In-Reply-To: <540488.patch.a16f93f8dad4@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.patch.a16f93f8dad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639146747
X-GitHub-Login: SuperSandro2000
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

We did not want to make mainProgram depend on pname. Why not use flavor?
