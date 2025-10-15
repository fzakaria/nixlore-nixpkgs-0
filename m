From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-still: 24.8.7.2 -> 25.2.6.2
Date: Wed, 15 Oct 2025 11:02:14 +0000
Message-ID: <452206.rc2432138664@nixpkgs.nixlore.dev>
In-Reply-To: <452206.patch.b428f6a1da56@nixpkgs.nixlore.dev>
References: <452206@nixpkgs.nixlore.dev> <452206.patch.b428f6a1da56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452206#discussion_r2432138664
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -594,6 +587,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # cannot find headers, no idea why
>      "--without-system-boost"
> +
> +    "--with-system-rhino"
> +    "--with-rhino-jar=${rhino}/share/java/js.jar"
> +
> +    "--without-system-java-websocket"

I believe moving this around has caused rebuild of other libreoffice-* packages. Should I move it back without the variant guard?
