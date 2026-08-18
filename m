From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxysql: drop
Date: Tue, 18 Aug 2026 21:15:41 +0000
Message-ID: <554065.patch.6f1153f9b222@nixpkgs.nixlore.dev>
In-Reply-To: <554065@nixpkgs.nixlore.dev>
References: <554065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554065/commits/6f1153f9b2221ef36e54be37cbac3399b579a684
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxysql/btree-cstdint.patch  |  16 --
 .../by-name/pr/proxysql/dont-phone-home.patch |  12 -
 pkgs/by-name/pr/proxysql/makefiles.patch      | 199 ---------------
 pkgs/by-name/pr/proxysql/package.nix          | 233 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 1 insertion(+), 460 deletions(-)
 delete mode 100644 pkgs/by-name/pr/proxysql/btree-cstdint.patch
 delete mode 100644 pkgs/by-name/pr/proxysql/dont-phone-home.patch
 delete mode 100644 pkgs/by-name/pr/proxysql/makefiles.patch
 delete mode 100644 pkgs/by-name/pr/proxysql/package.nix

diff --git a/pkgs/by-name/pr/proxysql/btree-cstdint.patch b/pkgs/by-name/pr/proxysql/btree-cstdint.patch
deleted file mode 100644
index c5eae1c371d2..000000000000
--- a/pkgs/by-name/pr/proxysql/btree-cstdint.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-The vendored copy of Google's cpp-btree relies on <cstdint> being pulled in
-transitively.  libstdc++ 15 no longer does so, which makes uint8_t/uint16_t
-undeclared, and the resulting fallback to int trips the kNodeValues
-COMPILE_ASSERT with a "1 << 32" shift.
-
-diff --git a/include/btree.h b/include/btree.h
---- a/include/btree.h
-+++ b/include/btree.h
-@@ -104,6 +104,7 @@
- #include <stddef.h>
- #include <string.h>
- #include <sys/types.h>
-+#include <cstdint>
- #include <algorithm>
- #include <functional>
- #include <iostream>
diff --git a/pkgs/by-name/pr/proxysql/dont-phone-home.patch b/pkgs/by-name/pr/proxysql/dont-phone-home.patch
deleted file mode 100644
index 7c4244fd22f7..000000000000
--- a/pkgs/by-name/pr/proxysql/dont-phone-home.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/main.cpp b/src/main.cpp
-index 382b4236..4e1ecc62 100644
---- a/src/main.cpp
-+++ b/src/main.cpp
-@@ -201,6 +201,7 @@ static char * main_check_latest_version() {
-  * @return NULL.
-  */
- void * main_check_latest_version_thread(void *arg) {
-+	return NULL;
- 	set_thread_name("CheckLatestVers");
- 	// Fetch the latest version information
- 	char * latest_version = main_check_latest_version();
diff --git a/pkgs/by-name/pr/proxysql/makefiles.patch b/pkgs/by-name/pr/proxysql/makefiles.patch
deleted file mode 100644
index bc47db822b4a..000000000000
--- a/pkgs/by-name/pr/proxysql/makefiles.patch
+++ /dev/null
@@ -1,199 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 01aa5730..6c71b3a5 100644
---- a/Makefile
-+++ b/Makefile
-@@ -81,10 +81,7 @@ endif
- export MAKEOPT := -j${NPROCS}
- 
- ### systemd
--SYSTEMD := 0
--ifeq ($(wildcard /usr/lib/systemd/system), /usr/lib/systemd/system)
--	SYSTEMD := 1
--endif
-+SYSTEMD := 1
- 
- ### check user/group
- USERCHECK := $(shell getent passwd proxysql)
-@@ -415,16 +412,10 @@ cleanbuild:
- 
- .PHONY: install
- install: src/proxysql
--	install -m 0755 src/proxysql /usr/bin
--	install -m 0600 etc/proxysql.cnf /etc
--	if [ ! -d /var/lib/proxysql ]; then mkdir /var/lib/proxysql ; fi
--ifeq ($(findstring proxysql,$(USERCHECK)),)
--	@echo "Creating proxysql user and group"
--	useradd -r -U -s /bin/false proxysql
--endif
-+	install -m 0755 src/proxysql $(out)/bin
-+	install -m 0600 etc/proxysql.cnf $(out)/etc
- ifeq ($(SYSTEMD), 1)
--	install -m 0644 systemd/system/proxysql.service /usr/lib/systemd/system/
--	systemctl enable proxysql.service
-+	install -m 0644 systemd/system/proxysql.service $(out)/lib/systemd/system/
- else
- 	install -m 0755 etc/init.d/proxysql /etc/init.d
- ifeq ($(DISTRO),"CentOS Linux")
-diff --git a/deps/Makefile b/deps/Makefile
-index 87d2a20e..505e069a 100644
---- a/deps/Makefile
-+++ b/deps/Makefile
-@@ -61,27 +61,22 @@ default: $(targets)
- ### deps targets
- 
- libinjection/libinjection/src/libinjection.a:
--	cd libinjection && rm -rf libinjection-*/ || true
--	cd libinjection && tar -zxf libinjection-3.10.0.tar.gz
- ifneq ($(CENTOSVER),6)
--	cd libinjection/libinjection && patch -p1 < ../update-build-py3.diff
- 	cd libinjection/libinjection && patch -p1 < ../libinjection_sqli.c.patch
- endif
- ifeq ($(UNAME_S),Darwin)
- 	sed -i '' 's/CC=/CC?=/' libinjection/libinjection/src/Makefile
- else
- 	sed -i -e 's/CC=/CC?=/' libinjection/libinjection/src/Makefile
- endif
- 	cd libinjection/libinjection && CC=${CC} CXX=${CXX} ${MAKE}
- 
- libinjection: libinjection/libinjection/src/libinjection.a
- 
- include ../common_mk/openssl_flags.mk
- include ../common_mk/openssl_version_check.mk
- 
- libhttpserver/libhttpserver/build/src/.libs/libhttpserver.a: libmicrohttpd/libmicrohttpd/src/microhttpd/.libs/libmicrohttpd.a re2/re2/obj/libre2.a
--	cd libhttpserver && rm -rf libhttpserver-*/ || true
--	cd libhttpserver && tar -zxf libhttpserver-*.tar.gz
- 	cd libhttpserver/libhttpserver && patch -p1 < ../noexcept.patch
- 	cd libhttpserver/libhttpserver && patch -p1 < ../re2_regex.patch
- 	cd libhttpserver/libhttpserver && patch -p1 < ../final_val_post_process.patch
-@@ -99,77 +94,66 @@ libhttpserver: libhttpserver/libhttpserver/build/src/.libs/libhttpserver.a
- 
- 
- libev/libev/.libs/libev.a:
--	cd libev && rm -rf libev-*/ || true
--	cd libev && tar -zxf libev-*.tar.gz
- 	cd libev/libev && patch ev.c < ../ev.c-multiplication-overflow.patch
- 	cd libev/libev && ./configure
- 	cd libev/libev && CC=${CC} CXX=${CXX} ${MAKE}
- 
- ev: libev/libev/.libs/libev.a
- 
- 
- coredumper/coredumper/src/libcoredumper.a:
- 	cd coredumper && rm -rf coredumper-*/ || true
- 	cd coredumper && tar -zxf coredumper-*.tar.gz
- 	cd coredumper/coredumper && patch -p1 < ../includes.patch
--	cd coredumper/coredumper && cmake . -DBUILD_TESTING=OFF -DBUILD_SHARED_LIBS=OFF -DCMAKE_BUILD_TYPE=Debug
-+	cd coredumper/coredumper && cmake . -DBUILD_TESTING=OFF -DBUILD_SHARED_LIBS=OFF -DCMAKE_BUILD_TYPE=Debug -DCMAKE_POLICY_VERSION_MINIMUM=3.5
- 	cd coredumper/coredumper && CC=${CC} CXX=${CXX} ${MAKE}
- coredumper: coredumper/coredumper/src/libcoredumper.a
- 
- curl/curl/lib/.libs/libcurl.a:
--	cd curl && rm -rf curl-*/ || true
--	cd curl && tar -zxf curl-*.tar.gz
- #	cd curl/curl && ./configure --disable-debug --disable-ftp --disable-ldap --disable-ldaps --disable-rtsp --disable-proxy --disable-dict --disable-telnet --disable-tftp --disable-pop3 --disable-imap --disable-smb --disable-smtp --disable-gopher --disable-manual --disable-ipv6 --disable-sspi --disable-crypto-auth --disable-ntlm-wb --disable-tls-srp --without-nghttp2 --without-libidn2 --without-libssh2 --without-brotli --with-ssl=$(shell pwd)/../../libssl/openssl/ && CC=${CC} CXX=${CXX} ${MAKE}
- 	cd curl/curl && autoreconf -fi
- ifeq ($(UNAME_S),Darwin)
- 	cd curl/curl && patch configure < ../configure.patch
- endif
- 	cd curl/curl && CPPFLAGS="-I$(SSL_IDIR)" LDFLAGS="$(LIB_SSL_PATH) $(LIB_CRYPTO_PATH)" ./configure --disable-debug --disable-ftp --disable-ldap --disable-ldaps --disable-rtsp --disable-proxy --disable-dict --disable-telnet --disable-tftp --disable-pop3 --disable-imap --disable-smb --disable-smtp --disable-gopher --disable-manual --disable-ipv6 --disable-sspi --disable-ntlm-wb --disable-tls-srp --without-nghttp2 --without-libidn2 --without-libssh2 --without-brotli --without-librtmp --without-libpsl --without-zstd --with-ssl --enable-shared=yes
- 	cd curl/curl && CFLAGS=-fPIC CC=${CC} CXX=${CXX} ${MAKE}
- 
- curl: curl/curl/lib/.libs/libcurl.a
- 
- 
- libmicrohttpd/libmicrohttpd/src/microhttpd/.libs/libmicrohttpd.a:
--	cd libmicrohttpd && rm -rf libmicrohttpd-*/ || true
--	cd libmicrohttpd && tar -zxf libmicrohttpd-*.tar.gz
--#	cd libmicrohttpd/libmicrohttpd && patch src/microhttpd/connection.c < ../connection.c-snprintf-overflow.patch
- 	cd libmicrohttpd/libmicrohttpd && ./configure --enable-https && CC=${CC} CXX=${CXX} ${MAKE}
- 
- microhttpd: libmicrohttpd/libmicrohttpd/src/microhttpd/.libs/libmicrohttpd.a
- 
- 
- cityhash/cityhash/src/.libs/libcityhash.a:
- 	cd cityhash && rm -rf cityhash-*/ || true
- 	cd cityhash && tar -zxf cityhash-*.tar.gz
- 	cd cityhash/cityhash && cp ../config.guess . && chmod +x config.guess && cp ../config.sub . && chmod +x config.sub
- 	cd cityhash/cityhash && ./configure && CC=${CC} CXX=${CXX} ${MAKE}
- 
- cityhash: cityhash/cityhash/src/.libs/libcityhash.a
- 
- 
- lz4/lz4/lib/liblz4.a:
--	cd lz4 && rm -rf lz4-*/ || true
--	cd lz4 && tar -zxf lz4-*.tar.gz
- 	cd lz4/lz4 && CC=${CC} CXX=${CXX} ${MAKE}
- 
- lz4: lz4/lz4/lib/liblz4.a
- 
- 
- clickhouse-cpp/clickhouse-cpp/clickhouse/libclickhouse-cpp-lib-static.a:
- 	cd clickhouse-cpp && rm -rf clickhouse-cpp-*/ || true
- 	cd clickhouse-cpp && tar -zxf v2.3.0.tar.gz
- 	cd clickhouse-cpp && ln -fs clickhouse-cpp-*/ clickhouse-cpp
- 	cd clickhouse-cpp/clickhouse-cpp && patch clickhouse/base/wire_format.h < ../wire_format.patch
--	cd clickhouse-cpp/clickhouse-cpp && cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo .
-+	cd clickhouse-cpp/clickhouse-cpp && cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_POLICY_VERSION_MINIMUM=3.5 .
- 	cd clickhouse-cpp/clickhouse-cpp && CC=${CC} CXX=${CXX} ${MAKE}
- 
- clickhouse-cpp: clickhouse-cpp/clickhouse-cpp/clickhouse/libclickhouse-cpp-lib-static.a
- 
- 
- libdaemon/libdaemon/libdaemon/.libs/libdaemon.a:
--	cd libdaemon && rm -rf libdaemon-*/ || true
--	cd libdaemon && tar -zxf libdaemon-0.14.tar.gz
- 	cd libdaemon/libdaemon && patch -p0 < ../daemon_fork_umask.patch
- 	cd libdaemon/libdaemon && cp ../config.guess . && chmod +x config.guess && cp ../config.sub . && chmod +x config.sub && ./configure --disable-examples
- 	cd libdaemon/libdaemon && CC=${CC} CXX=${CXX} ${MAKE}
-@@ -194,7 +178,7 @@ mariadb-client-library/mariadb_client/libmariadb/libmariadbclient.a:
- 	cd mariadb-client-library && rm -rf mariadb-connector-c-*/ || true
- 	cd mariadb-client-library && tar -zxf mariadb-connector-c-3.3.8-src.tar.gz
- 	cd mariadb-client-library/mariadb_client && patch -p0 < ../plugin_auth_CMakeLists.txt.patch
--	cd mariadb-client-library/mariadb_client && cmake . -Wno-dev -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOPENSSL_ROOT_DIR=$(SSL_IDIR) -DOPENSSL_LIBRARIES=$(SSL_LDIR) -DICONV_LIBRARIES=$(brew --prefix libiconv)/lib -DICONV_INCLUDE=$(brew --prefix libiconv)/include .
-+	cd mariadb-client-library/mariadb_client && cmake . -Wno-dev -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DCMAKE_C_FLAGS=-std=gnu17 -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOPENSSL_ROOT_DIR=$(SSL_IDIR) -DOPENSSL_LIBRARIES=$(SSL_LDIR) -DICONV_LIBRARIES=$(brew --prefix libiconv)/lib -DICONV_INCLUDE=$(brew --prefix libiconv)/include .
- ifeq ($(PROXYDEBUG),1)
- 	cd mariadb-client-library/mariadb_client && patch -p0 < ../ma_context.h.patch
- else ifeq ($(USEVALGRIND),1)
-@@ -253,18 +237,13 @@ sqlite3/sqlite3/sqlite3.o:
- sqlite3: sqlite3/sqlite3/sqlite3.o
- 
- libconfig/libconfig/lib/.libs/libconfig++.a:
--	cd libconfig && rm -rf libconfig-*/ || true
--	cd libconfig && tar -zxf libconfig-*.tar.gz
- 	cd libconfig/libconfig && ./configure --disable-examples
- 	cd libconfig/libconfig && CC=${CC} CXX=${CXX} ${MAKE}
- 
- libconfig: libconfig/libconfig/lib/.libs/libconfig++.a
- 
- 
- prometheus-cpp/prometheus-cpp/lib/libprometheus-cpp-core.a:
--	cd prometheus-cpp && rm -rf prometheus-cpp-*/ || true
--	cd prometheus-cpp && tar -zxf prometheus-cpp-*.tar.gz
--	cd prometheus-cpp && tar --strip-components=1 -zxf civetweb-*.tar.gz -C prometheus-cpp/3rdparty/civetweb
- 	cd prometheus-cpp/prometheus-cpp && patch -p1 < ../serial_exposer.patch
- 	cd prometheus-cpp/prometheus-cpp && patch -p1 < ../registry_counters_reset.patch
- 	cd prometheus-cpp/prometheus-cpp && patch -p1 < ../fix_old_distros.patch
-@@ -293,17 +272,13 @@ re2: re2/re2/obj/libre2.a
- 
- 
- pcre/pcre/.libs/libpcre.a:
--	cd pcre && rm -rf pcre-*/ || true
--	cd pcre && tar -zxf pcre-*.tar.gz
- 	cd pcre/pcre && patch pcretest.c < ../pcretest.c-multiplication-overflow.patch
- 	cd pcre/pcre && ./configure
- 	cd pcre/pcre && CC=${CC} CXX=${CXX} ${MAKE}
- 
- pcre: pcre/pcre/.libs/libpcre.a
- 
- postgresql/postgresql/src/interfaces/libpq/libpq.a:
--	cd postgresql && rm -rf postgresql-*/ || true
--	cd postgresql && tar -zxf postgresql-*.tar.gz
- 	cd postgresql/postgresql && patch -p0 < ../get_result_from_pgconn.patch
- 	cd postgresql/postgresql && patch -p0 < ../handle_row_data.patch
- 	cd postgresql/postgresql && patch -p0 < ../fmt_err_msg.patch
-@@ -361,4 +336,3 @@ cleanall:
- 	cd libusual && rm -rf libusual-*/ || true
- 	cd libscram && rm -rf lib/* obj/* || true
- .PHONY: cleanall
--
diff --git a/pkgs/by-name/pr/proxysql/package.nix b/pkgs/by-name/pr/proxysql/package.nix
deleted file mode 100644
index e31b2d20537d..000000000000
--- a/pkgs/by-name/pr/proxysql/package.nix
+++ /dev/null
@@ -1,233 +0,0 @@
-{
-  stdenv,
-  lib,
-  applyPatches,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  bison,
-  cmake,
-  pkg-config,
-  libtool,
-  civetweb,
-  coreutils,
-  curl,
-  flex,
-  gnutls,
-  libconfig,
-  libdaemon,
-  libev,
-  libgcrypt,
-  libinjection,
-  libmicrohttpd,
-  libuuid,
-  lz4,
-  nlohmann_json,
-  openssl,
-  pcre,
-  perl,
-  python3,
-  prometheus-cpp,
-  zlib,
-  texinfo,
-  postgresql_16,
-  icu,
-  libevent,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "proxysql";
-  version = "3.0.2";
-
-  src = fetchFromGitHub {
-    owner = "sysown";
-    repo = "proxysql";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kbfuUulEDPx/5tpp7uOkIXQuyaFYzos3crCvkWHSmHg=";
-  };
-
-  patches = [
-    ./makefiles.patch
-    ./dont-phone-home.patch
-    ./btree-cstdint.patch
-  ];
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    cmake
-    libtool
-    perl
-    pkg-config
-    python3
-    texinfo # for makeinfo
-  ];
-
-  buildInputs = [
-    bison
-    curl
-    flex
-    gnutls
-    icu
-    libevent
-    libgcrypt
-    libuuid
-    openssl
-    zlib
-  ];
-
-  enableParallelBuilding = true;
-
-  env.GIT_VERSION = finalAttrs.version;
-
-  dontConfigure = true;
-
-  # replace and fix some vendored dependencies
-  preBuild = # sh
-    ''
-      pushd deps
-
-      function replace_dep() {
-        local folder="$1"
-        local src="$2"
-        local symlink="$3"
-        local name="$4"
-
-        pushd "$folder"
-
-        rm -rf "$symlink"
-        if [ -d "$src" ]; then
-          cp -R "$src"/. "$symlink"
-          chmod -R u+w "$symlink"
-        else
-          tar xf "$src"
-          ln -s "$name" "$symlink"
-        fi
-
-        popd
-      }
-
-      ${lib.concatMapStringsSep "\n"
-        (
-          x:
-          ''replace_dep "${x.f}" "${x.p.src}" "${
-            x.p.pname or (builtins.parseDrvName x.p.name).name
-          }" "${x.p.name}"''
-        )
-        (
-          map
-            (x: {
-              inherit (x) f;
-              p = x.p // {
-                src = applyPatches {
-                  inherit (x.p) src patches;
-                };
-              };
-            })
-            [
-              {
-                f = "curl";
-                p = curl;
-              }
-              {
-                f = "libconfig";
-                p = libconfig;
-              }
-              {
-                f = "libdaemon";
-                p = libdaemon;
-              }
-              {
-                f = "libev";
-                p = libev;
-              }
-              {
-                f = "libinjection";
-                p = libinjection;
-              }
-              {
-                f = "libmicrohttpd";
-                p = libmicrohttpd;
-              }
-              {
-                f = "lz4";
-                p = lz4;
-              }
-              {
-                f = "pcre";
-                p = pcre;
-              }
-              {
-                f = "prometheus-cpp";
-                p = prometheus-cpp.overrideAttrs (
-                  finalAttrs: _: {
-                    version = "1.1.0";
-
-                    src = fetchFromGitHub {
-                      owner = "jupp0r";
-                      repo = "prometheus-cpp";
-                      tag = "v${finalAttrs.version}";
-                      hash = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
-                    };
-                  }
-                );
-              }
-              {
-                f = "postgresql";
-                p = postgresql_16;
-              }
-            ]
-        )
-      }
-
-      pushd libhttpserver
-      tar xf libhttpserver-*.tar.gz
-      sed -i s_/bin/pwd_${coreutils}/bin/pwd_g libhttpserver/configure.ac
-      popd
-
-      pushd json
-      rm json.hpp
-      ln -s ${nlohmann_json.src}/single_include/nlohmann/json.hpp .
-      popd
-
-      pushd prometheus-cpp/prometheus-cpp/3rdparty
-      replace_dep . "${civetweb.src}" civetweb
-      popd
-
-      pushd libmicrohttpd/libmicrohttpd
-      autoreconf
-      popd
-
-      pushd libconfig/libconfig
-      autoreconf
-      popd
-
-      pushd libdaemon/libdaemon
-      autoreconf
-      popd
-
-      pushd pcre/pcre
-      autoreconf
-      popd
-
-      popd
-      patchShebangs .
-    '';
-
-  preInstall = ''
-    mkdir -p $out/{etc,bin,lib/systemd/system}
-  '';
-
-  postInstall = ''
-    sed -i s_/usr/bin/proxysql_$out/bin/proxysql_ $out/lib/systemd/system/*.service
-  '';
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "High-performance MySQL proxy";
-    mainProgram = "proxysql";
-    homepage = "https://proxysql.com/";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f3b83d44a238..39df07638451 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2109,6 +2109,7 @@ mapAliases {
   protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
   prototool = throw "'prototool' has been removed. Use 'buf' instead."; # Added 2026-09-04
   proxmark3-rrg = throw "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'"; # Converted to throw 2025-10-27
+  proxysql = throw "'proxysql' has been removed because it was unmaintained within nixpkgs"; # Added 2026-09-08
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
