From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Fri, 19 Sep 2025 16:58:51 +0000
Message-ID: <443511.rc2363656190@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2353207826@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2353207826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2363656190
X-GitHub-Login: ungeskriptet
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

runtimeDependencies doesn't seem to work for alsa-lib and libGL, grooveauthor refuses to start without those libs in LD_LIBRARY_PATH. gtk3 seems fine though.
