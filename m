From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Fri, 16 Oct 2026 07:57:46 +0000
Message-ID: <568163.rc4292194208@nixpkgs.nixlore.dev>
In-Reply-To: <568163.rc4291694696@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.rc4291694696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4292194208
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch b/pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch
> @@ -0,0 +1,25 @@
> [...]
> + 	rm -f ogr_fdw_info$(X) ogr_fdw_info.o stringbuffer.o
> +
> +-install-exe: all
> ++$(DESTDIR)$(bindir):
> ++	mkdir -p $(DESTDIR)$(bindir)
> ++
> ++install-exe: all $(DESTDIR)$(bindir)
> + 	$(INSTALL_PROGRAM) ogr_fdw_info$(X) '$(DESTDIR)$(bindir)'

Granted, i did not test this, but my assumption is that `INSTALL_PROGRAM` will just create the missing directory in that case. But maybe I'm entirely mistaken.

This syntax is used, for example, here:

https://github.com/postgres/postgres/blob/eb7cc1d09e742d369540016455d0f55c619106f2/src/bin/psql/Makefile#L68
