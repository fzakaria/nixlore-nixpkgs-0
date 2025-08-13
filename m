From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Wed, 13 Aug 2025 15:45:48 +0000
Message-ID: <433137.rc2273874014@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#discussion_r2273874014
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7-zip/Makefile b/pkgs/by-name/_7/_7-zip/Makefile
> @@ -0,0 +1,90 @@
> [...]
> +DOCDIR7Z ?= $(DOCDIR)/7-zip
> +
> +EXEEXT ?=
> +SOEXT  ?= .so
> +
> +# preparing targets
> +AVAILABLE_PROGRAMS  = 7z 7zz 7za 7zr
> +AVAILABLE_LIBRARIES = 7z

I did all this templating out targets etc which was fairly fun to work out but can also be a bit complex.

Since we only have 4 programs & 1 library another option would be just fully inline targets e.g.

```make
# Console version
$(WORKDIR)/7z$(EXEEXT): | $(WORKDIR)
	@echo "Building 7z(EXEEXT) within CPP/7zip/UI/Console"
	$(MAKE) -C CPP/7zip/UI/Console -f ../../$(PLATFORM_MAKEFILE)
	@echo "Copying 7z$(EXEEXT) to $(WORKDIR)"
	cp CPP/7zip/UI/Console/b/*/7z$(EXEEXT) $(WORKDIR)/

# Standalone version of 7-Zip console that supports only 7z (reduced version)
$(WORKDIR)/7zr$(EXEEXT): | $(WORKDIR)
	@echo "Building 7zr(EXEEXT) within CPP/7zip/Bundles/Alone7z"
	$(MAKE) -C CPP/7zip/Bundles/Alone7z -f ../../$(PLATFORM_MAKEFILE)
	@echo "Copying 7zr$(EXEEXT) to $(WORKDIR)"
	cp CPP/7zip/Bundles/Alone7z/b/*/7zr$(EXEEXT) $(WORKDIR)/
	
# etc...

$(DESTDIR)$(BINDIR)/7z:
	@echo "Installing 7z to $(DESTDIR)$(BINDIR)"
	install -Dm555 -t $(DESTDIR)$(BINDIR) $(WORKDIR)/7z

$(DESTDIR)$(BINDIR)/7zr:
	@echo "Installing 7zr to $(DESTDIR)$(BINDIR)"
	install -Dm555 -t $(DESTDIR)$(BINDIR) $(WORKDIR)/7zr

# etc...
```

Or adjusting the build to go straight to the install dirs. Or consolidating all the installs.

Or alternatively moving to nix templating out commands in bash which would be pretty clean. I was just thinking there could be some benefits from nested `make` considering how much `make` it uses :shrug:

```nix
# quick psudocode draft
buildPhase = lib.forEach [ { exe = "blah"; dir = "blah"; } ] (prog: ''
  make -C ${prog.dir} -f ../../${platformMakefile}
  install -Dm555 -t $out/bin ${prog.dir}/b/*/${prog.exe}
'')
```
