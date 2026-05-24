From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 19:31:56 +0000
Message-ID: <523139.rc3295191597@nixpkgs.nixlore.dev>
In-Reply-To: <523139.r4353300216@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.r4353300216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295191597
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wangle/glog-0.7.patch b/pkgs/by-name/wa/wangle/glog-0.7.patch
> @@ -1,30 +1,132 @@
> [...]
> - find_package(fizz CONFIG REQUIRED)
> +@@ -78,7 +78,7 @@
> + endif()
>   find_package(fmt CONFIG REQUIRED)
>   find_package(OpenSSL REQUIRED)
>  -find_package(Glog REQUIRED)
>  +find_package(Glog CONFIG REQUIRED)
> + add_compile_definitions(GLOG_USE_GLOG_EXPORT)

This shouldn’t be necessary. Avoiding `GLOG_USE_GLOG_EXPORT` by using the correct CMake incantation is what this patch is for.
