From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Sun, 22 Nov 2026 03:30:14 +0000
Message-ID: <570031.rc4656447031@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4585180608@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4585180608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4656447031
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/cmake-deps.patch b/pkgs/by-name/li/libserial/cmake-deps.patch
> @@ -0,0 +1,77 @@
> +--- a/CMakeLists.txt	2026-11-03 21:11:33.034205545 -0500
> ++++ b/CMakeLists.txt	2026-11-03 21:11:33.038035938 -0500
> +@@ -42,10 +42,6 @@
> + # be set before call to FIND_PACKAGE(Threads).
> + #
> + SET(THREADS_HAVE_PTHREAD_ARG 1)
> +-FIND_PACKAGE(Doxygen REQUIRED)
> +-FIND_PACKAGE(Boost COMPONENTS unit_test_framework REQUIRED)

The upstream tests hardcode serial ports which the build system is not aware of, so the issue is not with boost but rather the matter or running the upstream tests or not.
