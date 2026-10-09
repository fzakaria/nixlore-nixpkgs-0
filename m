From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.sqlite: fix install phase
Date: Fri, 09 Oct 2026 11:20:19 +0000
Message-ID: <571224.c6079841509@nixpkgs.nixlore.dev>
In-Reply-To: <571224@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224#issuecomment-6079841509
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/Downloads
❯ curl -sL https://archive.ubuntu.com/ubuntu/pool/universe/s/sqliteodbc/sqliteodbc_0.99991.orig.tar.gz | tar xzO --wildcards '*/configure' | grep -n -A4 'etc/debian_version'
11804:if test -r /etc/debian_version ; then
11805-  DRVDIR="/odbc"
11806-else
11807-  DRVDIR=""
11808-fi

~/Downloads
❯ 
```

Thank you for the fix. I found why the failure depends on the host and having uncached 32bit/i686 vulkan/lunarg (ChaotixNyx flakes) inside extraPackage32 of steam.

The upstream configure script runs `test -r /etc/debian_version`. If the file exists, drvdir becomes `$(libdir)/odbc`. If not, drvdir becomes `$(libdir)`. The `install-3` target never creates either directory. In the Nix sandbox the file is absent, so libtool puts the files in `$out` and the old postInstall moved them. My CI builds on Ubuntu-runner without the full sandbox. The file is present there, so the build fails with "No such file or directory" at Makefile:156.
