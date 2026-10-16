From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freebsd.compat: stop installdirs from deleting the host's /sbin
Date: Fri, 16 Oct 2026 21:07:26 +0000
Message-ID: <574986.patch.554885ee88d5@nixpkgs.nixlore.dev>
In-Reply-To: <574986@nixpkgs.nixlore.dev>
References: <574986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574986/commits/554885ee88d5613448d0c18894b17e673d4a80d6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With an empty `DESTDIR` it ran `rm -rf /sbin`, which on Darwin is the
builder's real one.

Assisted-by: Claude Opus 5.5
---
 .../patches/15.0/compat-install-dirs.patch     | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/patches/15.0/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/15.0/compat-install-dirs.patch
index 74728b090bff..957ad90d201b 100644
--- a/pkgs/os-specific/bsd/freebsd/patches/15.0/compat-install-dirs.patch
+++ b/pkgs/os-specific/bsd/freebsd/patches/15.0/compat-install-dirs.patch
@@ -1,8 +1,7 @@
 diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
 --- a/tools/build/Makefile
 +++ b/tools/build/Makefile
-@@ -327,15 +327,15 @@ host-symlinks:
+@@ -492,15 +492,15 @@
  # and cross-tools stages. We do this here using mkdir since mtree may not exist
  # yet (this happens if we are crossbuilding from Linux/Mac).
  INSTALLDIR_LIST= \
@@ -27,10 +26,17 @@ index 948a5f9dfdb..592af84eeae 100644
  
  installdirs:
  	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
+@@ -511,16 +511,9 @@
+ # tools but adding the symlinks is easier and means all tools are also
+ # in the directory that they are installed to normally.
+ 
+-.for _dir in sbin usr/sbin usr/bin
+-# delete existing directories from before r340157
+-	@if [ -e ${DESTDIR}/${_dir} ] && [ ! -L ${DESTDIR}/${_dir} ]; then \
+-	    echo "removing old non-symlink ${DESTDIR}/${_dir}"; \
+-	    rm -rf "${DESTDIR}/${_dir}"; \
+-	fi
+-.endfor
 -	ln -sfn bin ${DESTDIR}/sbin
 -	ln -sfn ../bin ${DESTDIR}/usr/bin
 -	ln -sfn ../bin ${DESTDIR}/usr/sbin
