From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 15:51:05 +0000
Message-ID: <461881.rc3330502534@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329950616@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329950616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3330502534
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ++ additionalBinaries;
> +    in
> +    [
> +      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
> +      "--prefix PATH : ${lib.makeBinPath runtimeBins}"

If qt wrapper structuredAttrs support is the final blocker, I'm ok ignoring the nixpkgs-vet rule when merging this so long as we commit to enabling structuredAttrs once the qt wrapper hook is fixed.

I did see that some of the darwin-related threads haven't been addressed yet, though.
