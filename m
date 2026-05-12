From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 01:06:11 +0000
Message-ID: <515614.rc3223055025@nixpkgs.nixlore.dev>
In-Reply-To: <515614.patch.1860b778a5a8@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.patch.1860b778a5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3223055025
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/pthread-darwin.patch b/pkgs/by-name/li/libfyaml/pthread-darwin.patch
> @@ -0,0 +1,18 @@
> [...]
> + 	PTHREAD_LIBS="-lpthread"
> + fi
> +@@ -256,4 +257,4 @@
> + LIBM="$ac_cv_search_trunc"
> +-if test "x$LIBM" = "xno" || test "x$LIBM" = "xyes" ; then
> ++if test "x$LIBM" = "xno" || test "x$LIBM" = "xyes" || test "x$LIBM" = "xnone required" ; then
> + 	LIBM=""
> + fi

Since this has hunk nothing to do with pthreads, and as far as I can tell it exists for a completely different reason from the pthreads part of the patch, it should probably be in a separate patch file, right?
