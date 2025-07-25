From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Fri, 25 Jul 2025 07:55:20 +0000
Message-ID: <428032.rc2230428947@nixpkgs.nixlore.dev>
In-Reply-To: <428032.rc2229871789@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.rc2229871789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2230428947
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,81 +1,92 @@
> [...]
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isLinux ''
>      wrapProgram $out/bin/tev \
>        "''${gappsWrapperArgs[@]}" \
> -      --prefix PATH ":" "${zenity}/bin"
> +      --prefix PATH ":" "${zenity}/bin" \
> +      --prefix LD_LIBRARY_PATH ":" "${
> +        lib.makeLibraryPath [

Okay, I went with this approach after some extra googling on best practices. Seems to work -- no more LD_LIBRARY_PATH wrapping needed.

Thank you very much for the feedback. I'm still very new to nixOS, so appreciate the learning opportunity.
