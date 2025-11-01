From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: fix build with cmake 4
Date: Sat, 01 Nov 2025 23:13:29 +0000
Message-ID: <455108.rc2483990392@nixpkgs.nixlore.dev>
In-Reply-To: <455108.rc2483984180@nixpkgs.nixlore.dev>
References: <455108@nixpkgs.nixlore.dev> <455108.rc2483984180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455108#discussion_r2483990392
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch b/pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch
> @@ -0,0 +1,12 @@
> [...]
> +index daed8c3..9a45245 100644
> +--- a/Makefile.in
> ++++ b/Makefile.in
> +@@ -178,6 +178,7 @@ brotli-$(BROTLI_VERSION).tar.gz:
> +
> + $(brotli_static_libs): brotli-$(BROTLI_VERSION).tar.gz
> + 	tar xf brotli-$(BROTLI_VERSION).tar.gz
> ++	patch -d brotli-$(BROTLI_VERSION) -p1 < $(BROTLI_CMAKE_PATCH)

That makes sense.

I don't have a preference about whether this PR is merged; I don't use this package (just opened this to help out with the CMake migration) and unfortunately I currently have neither the motivation nor the bandwidth to work on the better fix.
