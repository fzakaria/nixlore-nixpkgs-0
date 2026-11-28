From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benchmark: init at 1.10.0
Date: Sat, 28 Nov 2026 12:02:18 +0000
Message-ID: <440766.rc4726889221@nixpkgs.nixlore.dev>
In-Reply-To: <440766.rc4230460480@nixpkgs.nixlore.dev>
References: <440766@nixpkgs.nixlore.dev> <440766.rc4230460480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440766#discussion_r4726889221
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchmark/package.nix b/pkgs/by-name/be/benchmark/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cmakeFlags = [
> +    "-DBENCHMARK_USE_BUNDLED_GTEST=OFF"
> +    "-DBENCHMARK_ENABLE_GTEST_TESTS=OFF"
> +    "-DBENCHMARK_ENABLE_TESTING=OFF"
> +    "-DBENCHMARK_DOWNLOAD_DEPENDENCIES=OFF"
> +  ];
> +
> +  strictDeps = true;

the versionCheckHook is accourding the docs usually used as `installCheckInput` and therefore controlled through the `doInstallCeck` flag. Because `benchmark` is a library, this won't work. It would only work, if benchmark would have a `meta.mainProgram`
