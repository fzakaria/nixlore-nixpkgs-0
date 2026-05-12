From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 01:04:51 +0000
Message-ID: <515614.rc3223051504@nixpkgs.nixlore.dev>
In-Reply-To: <515614.patch.1860b778a5a8@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.patch.1860b778a5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3223051504
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/pthread-darwin.patch b/pkgs/by-name/li/libfyaml/pthread-darwin.patch
> @@ -0,0 +1,18 @@
> [...]
> + 
> +-# in some cases PTHREAD_LIBS is empty - force -lpthread */
> +-if test "x$PTHREAD_LIBS" = "x"; then
> ++# In some cases PTHREAD_LIBS is empty; force -lpthread only when PTHREAD_CFLAGS
> ++# also provides no pthread support (e.g. on Darwin, -pthread in CFLAGS suffices).
> ++if test "x$PTHREAD_LIBS" = "x" && test "x$PTHREAD_CFLAGS" = "x"; then
> + 	PTHREAD_LIBS="-lpthread"
> + fi

Does this change fix the build for some package that depends on libfyaml, or is it here for some non-build-failure-related reason?
