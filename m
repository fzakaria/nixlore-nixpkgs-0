From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboprf: 0.9.2 -> 0.9.3
Date: Thu, 01 Jan 2026 18:18:47 +0000
Message-ID: <475753.rc2656533221@nixpkgs.nixlore.dev>
In-Reply-To: <475753.patch.881ee58e286c@nixpkgs.nixlore.dev>
References: <475753@nixpkgs.nixlore.dev> <475753.patch.881ee58e286c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475753#discussion_r2656533221
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboprf/no-static.patch b/pkgs/by-name/li/liboprf/no-static.patch
> @@ -1,22 +1,21 @@
> [...]
>  +INSTALL_EXT=$(STATICEXT)
>  +ifeq ($(findstring -shared,$(LDFLAGS)),)
>  +	INSTALL_EXT=$(SOEXT)
>  +endif
>  +
>  +install-oprf: $(DESTDIR)$(PREFIX)/lib/liboprf.$(INSTALL_EXT) \
> +	$(DESTDIR)$(PREFIX)/$(DEBUGDIR)/liboprf.$(SOEXT).debug \
> +	$(DESTDIR)$(PREFIX)/lib/liboprf.$(STATICEXT) \

This is not right.  The original patch is to only install either .so or .a, but the new one will always install .a.
