From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Thu, 02 Oct 2025 21:23:08 +0000
Message-ID: <448078.rc2400099694@nixpkgs.nixlore.dev>
In-Reply-To: <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev> <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#discussion_r2400099694
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>      cp -r usr/share $out/share
>      substitute usr/share/applications/com.bitwig.BitwigStudio.desktop \
>        $out/share/applications/com.bitwig.BitwigStudio.desktop \
> -      --replace /usr/bin/bitwig-studio $out/bin/bitwig-studio
> +      --replace-fail bitwig-studio $out/bin/bitwig-studio

Do this still work? This seems like it would create a `/sur/bin/$out/bin/bitwig-studio`
