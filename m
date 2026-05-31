From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 08:48:31 +0000
Message-ID: <461881.rc3329950616@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329950616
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

With structuredAttrs, each argument must be a separate list element. You can't use spaces to separate arguments.


```suggestion
      "--set" "LD_LIBRARY_PATH" "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
      "--prefix" "PATH" ":" (lib.makeBinPath runtimeBins)
```

_(This is actually one of the main _benefits_ of structuredAttrs)_

Same for
```diff
- "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
+ "--prefix" "POLYMC_JAVA_PATHS" ":" (lib.makeSearchPath "bin/java" jdks)
```

of course. And any other lists of cli arguments we pass in via derivation attrs.
