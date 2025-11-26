From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 11:42:05 +0000
Message-ID: <465019.rc2564657823@nixpkgs.nixlore.dev>
In-Reply-To: <465019.rc2564076008@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.rc2564076008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564657823
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +      $out/share/icons/hicolor/scalable/apps/fladder.svg
> +  '';
> +
> +  # Wrap the executable to find libraries loaded at runtime (dlopen)
> +  postFixup = ''
> +    wrapProgram $out/bin/Fladder \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDependencies}
> +  '';

Apologies for the previous comment, noticed your other comment after that, this should be fixed now
