From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: fix build with cmake 4
Date: Sat, 01 Nov 2025 23:22:41 +0000
Message-ID: <455108.rc2483993916@nixpkgs.nixlore.dev>
In-Reply-To: <455108.rc2483984180@nixpkgs.nixlore.dev>
References: <455108@nixpkgs.nixlore.dev> <455108.rc2483984180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455108#discussion_r2483993916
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

After bringing this up in [the security discussions](https://matrix.to/#/!ATURSDtpSAgOTfvtbq:lossy.network/$gexP9cIUykokz7ef-mfeLo4hTPKXB2PW2sC3I_Gdhik?via=nixos.org&via=matrix.org&via=stratum0.org) matrix room, people also noticed `curl-impersonate-ff` uses old versions of boringssl (not ancient, but old) and does not reliably stay on top of curl updates and more. So yeah, security of this seems like a mess, i won't merge this. I appreciate your attempt at fixing the build, but looking at the security of this, a drop is the more appropriate direction to take this.
