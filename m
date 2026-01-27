From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: use `hostPlatform.is64bit` for `$out/usr/lib`
Date: Tue, 27 Jan 2026 11:07:26 +0000
Message-ID: <469758.rc2731480614@nixpkgs.nixlore.dev>
In-Reply-To: <469758.rc2702772549@nixpkgs.nixlore.dev>
References: <469758@nixpkgs.nixlore.dev> <469758.rc2702772549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469758#discussion_r2731480614
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -46,14 +46,8 @@ let
> [...]
> -    {
> -      "i686-linux" = "lib32";
> -      "x86_64-linux" = "lib64";
> -      "aarch64-linux" = "lib64";
> -    }
> -    .${stdenv.system} or (throw "Please expand list of system with defaultLib for '${stdenv.system}'");
> +  # What should $out/usr/lib be linked to: lib or lib64?
> +  defaultLib = if stdenv.hostPlatform.is64bit then "lib64" else "lib";

I don't quite follow how that's a self-targeting link (it links to `/usr` not `$out/usr`), but I can't argue with your error. I'll go back to the alternative proposal in the PR description.
