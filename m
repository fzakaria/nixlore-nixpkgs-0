From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: fix build with cmake 4
Date: Sat, 01 Nov 2025 23:03:57 +0000
Message-ID: <455108.rc2483988061@nixpkgs.nixlore.dev>
In-Reply-To: <455108.rc2483984180@nixpkgs.nixlore.dev>
References: <455108@nixpkgs.nixlore.dev> <455108.rc2483984180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455108#discussion_r2483988061
X-GitHub-Login: GrimmTheShrimp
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

well, kind of. Unvendoring brotli and using our nixpkgs brotli would *also* fix the cmake issues.
And as it stands, no unsuspecting user will currently install `curl-impersonate-ff`, because it does not build. If we merge the bodge fix here, then we'd be endandering users again.

So yes, technically the cmake fix can happen before the unvendoring, but i am not a super big fan of that approach...
