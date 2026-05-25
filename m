From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 01:25:24 +0000
Message-ID: <523139.rc3295690497@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3295191597@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3295191597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295690497
X-GitHub-Login: iniw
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

Should be good now :)
