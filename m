From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboprf: don't install static libraries
Date: Mon, 17 Nov 2025 02:41:23 +0000
Message-ID: <462352.rc2532485683@nixpkgs.nixlore.dev>
In-Reply-To: <462352.patch.8ed697bf937a@nixpkgs.nixlore.dev>
References: <462352@nixpkgs.nixlore.dev> <462352.patch.8ed697bf937a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462352#discussion_r2532485683
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboprf/no-static.patch b/pkgs/by-name/li/liboprf/no-static.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/noise_xk/makefile
> ++++ b/noise_xk/makefile
> +@@ -56,7 +56,7 @@ clean:
> + liboprf-noiseXK.$(SOEXT).$(SOVER): liboprf-noiseXK.$(SOEXT)
> + 	ln -sf $^ $@
> + 
> +-install: $(DESTDIR)$(PREFIX)/lib/liboprf-noiseXK.$(SOEXT) $(DESTDIR)$(PREFIX)/lib/liboprf-noiseXK.$(STATICEXT) $(DESTDIR)$(PREFIX)/include/oprf/noiseXK
> ++install: $(DESTDIR)$(PREFIX)/lib/liboprf-noiseXK.$(SOEXT) $(DESTDIR)$(PREFIX)/include/oprf/noiseXK

Can we make it decide if it should install static libs?

Like

```
ifeq ($(findstring -shared,$(LDFLAGS)),)
    INSTALL_LIBS := $(DESTDIR)$(PREFIX)/lib/liboprf-noiseXK.$(SOEXT)
else
    INSTALL_LIBS := $(DESTDIR)$(PREFIX)/lib/liboprf-noiseXK.$(STATICEXT)
endif

install: $(INSTALL_LIBS) $(DESTDIR)$(PREFIX)/include/oprf/noiseXK
```
