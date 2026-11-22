From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: disable flaky tests on aarch64-linux
Date: Sun, 22 Nov 2026 09:14:56 +0000
Message-ID: <572051.rc4657483274@nixpkgs.nixlore.dev>
In-Reply-To: <572051.patch.b1cf92b5fdae@nixpkgs.nixlore.dev>
References: <572051@nixpkgs.nixlore.dev> <572051.patch.b1cf92b5fdae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572051#discussion_r4657483274
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -188,11 +188,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "executors_serial_executor_test.SerialExecutorTest/*.RecursiveAdd"
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      "concurrency_cache_locality_test.CacheLocality.BenchmarkSysfs"
>      "concurrency_cache_locality_test.CacheLocality.LinuxActual"
>    ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    # very strict timing constraints, will fail under load

I would disable them unconditionally, but this is also okay
