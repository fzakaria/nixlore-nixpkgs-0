From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Tue, 16 Sep 2025 17:38:59 +0000
Message-ID: <443511.rc2353207826@nixpkgs.nixlore.dev>
In-Reply-To: <443511.r3231026074@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.r3231026074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2353207826
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    makeWrapper $out/opt/GrooveAuthor $out/bin/GrooveAuthor \
> +      --set DOTNET_ROOT ${dotnetCorePackages.runtime_8_0}/share/dotnet \
> +      --suffix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          alsa-lib
> +          gtk3
> +          libGL
> +        ]

Add these to `buildInputs`, autopatchelf can fix it up. Unless they are dlopened then add those to `runtimeDependencies`.
