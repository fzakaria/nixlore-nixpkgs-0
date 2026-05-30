From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectd{,-data}: move to by-name
Date: Sat, 30 May 2026 17:17:16 +0000
Message-ID: <526039.patch.23f4d3e8f790@nixpkgs.nixlore.dev>
In-Reply-To: <526039@nixpkgs.nixlore.dev>
References: <526039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526039/commits/23f4d3e8f790d22732e1d9d059e0ba9de739b212
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52aa559ef3d1186497da48ee5e13ff6cf8097d47)
---
 pkgs/by-name/co/collectd-data/package.nix |  14 ++
 pkgs/by-name/co/collectd/package.nix      |  93 ++++++++++
 pkgs/by-name/co/collectd/plugins.nix      | 200 ++++++++++++++++++++++
 pkgs/tools/system/collectd/data.nix       |  14 --
 pkgs/tools/system/collectd/default.nix    |  93 ----------
 pkgs/tools/system/collectd/plugins.nix    | 200 ----------------------
 pkgs/top-level/all-packages.nix           |   4 -
 7 files changed, 307 insertions(+), 311 deletions(-)
 create mode 100644 pkgs/by-name/co/collectd-data/package.nix
 create mode 100644 pkgs/by-name/co/collectd/package.nix
 create mode 100644 pkgs/by-name/co/collectd/plugins.nix
 delete mode 100644 pkgs/tools/system/collectd/data.nix
 delete mode 100644 pkgs/tools/system/collectd/default.nix
 delete mode 100644 pkgs/tools/system/collectd/plugins.nix

diff --git a/pkgs/by-name/co/collectd-data/package.nix b/pkgs/by-name/co/collectd-data/package.nix
new file mode 100644
index 000000000000..52e394db40b8
--- /dev/null
+++ b/pkgs/by-name/co/collectd-data/package.nix
@@ -0,0 +1,14 @@
+{ stdenv, collectd }:
+
+stdenv.mkDerivation {
+  pname = "collectd-data";
+  inherit (collectd) meta src version;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    install -Dm444 -t $out/share/collectd/ src/*.{db,conf}
+  '';
+}
diff --git a/pkgs/by-name/co/collectd/package.nix b/pkgs/by-name/co/collectd/package.nix
new file mode 100644
index 000000000000..f9359ae08dc7
--- /dev/null
+++ b/pkgs/by-name/co/collectd/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  callPackage,
+  autoreconfHook,
+  pkg-config,
+  libtool,
+  bison,
+  flex,
+  perl,
+  nixosTests,
+  enabledPlugins ? null,
+}:
+let
+  plugins = callPackage ./plugins.nix { inherit enabledPlugins; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "collectd";
+  version = "5.12.0";
+
+  src = fetchFromGitHub {
+    owner = "collectd";
+    repo = "collectd";
+    tag = "collectd-${finalAttrs.version}";
+    hash = "sha256-UTlCY1GPRpbdQFLFUDjNr1PgEdGv4WNtjr8TYbxHK5A=";
+  };
+
+  # All of these are going to be included in the next release
+  patches = [
+    # fix -t never printing syntax errors
+    # should be included in next release
+    (fetchpatch {
+      name = "fix-broken-dash-t-option.patch";
+      url = "https://github.com/collectd/collectd/commit/3f575419e7ccb37a3b10ecc82adb2e83ff2826e1.patch";
+      hash = "sha256-XkDxLITmG0FLpgf8Ut1bDqulM4DmPs8Xrec2QB1tkks=";
+    })
+    (fetchpatch {
+      name = "no_include_longintrepr.patch";
+      url = "https://github.com/collectd/collectd/commit/623e95394e0e62e7f9ced2104b786d21e9c0bf53.patch";
+      hash = "sha256-0eD7yNW3TWVyNMpLsADhYFDvy6COoCaI0kS1XJrwDgM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    bison
+    flex
+    perl # for pod2man
+  ];
+
+  buildInputs = [
+    libtool
+  ]
+  ++ plugins.buildInputs;
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--disable-werror"
+  ]
+  ++ plugins.configureFlags
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "--with-fp-layout=nothing" ];
+
+  # Used in `src/virt.c`
+  env.NIX_CFLAGS_COMPILE = "-DATTRIBUTE_UNUSED=__attribute__((unused))";
+
+  # do not create directories in /var during installPhase
+  postConfigure = ''
+    substituteInPlace Makefile --replace-fail '$(mkinstalldirs) $(DESTDIR)$(localstatedir)/' '#'
+  '';
+
+  postInstall = ''
+    if [ -d $out/share/collectd/java ]; then
+      mv $out/share/collectd/java $out/share/
+    fi
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.tests = {
+    inherit (nixosTests) collectd;
+  };
+
+  meta = {
+    description = "Daemon which collects system performance statistics periodically";
+    homepage = "https://collectd.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bjornfor ];
+  };
+})
diff --git a/pkgs/by-name/co/collectd/plugins.nix b/pkgs/by-name/co/collectd/plugins.nix
new file mode 100644
index 000000000000..b871112d14bf
--- /dev/null
+++ b/pkgs/by-name/co/collectd/plugins.nix
@@ -0,0 +1,200 @@
+{
+  lib,
+  stdenv,
+  curl,
+  hiredis,
+  iptables,
+  jdk,
+  libatasmart,
+  libdbi,
+  libesmtp,
+  libgcrypt,
+  libmemcached,
+  cyrus_sasl,
+  libmodbus,
+  libmicrohttpd,
+  libmnl,
+  libmysqlclient,
+  libnotify,
+  gdk-pixbuf,
+  liboping,
+  libpcap,
+  libpq,
+  libsigrok,
+  libvirt,
+  libxml2,
+  lua,
+  lvm2,
+  lm_sensors,
+  mongoc,
+  mosquitto,
+  net-snmp,
+  openldap,
+  openipmi,
+  perl,
+  protobufc,
+  python3,
+  rabbitmq-c,
+  rdkafka,
+  riemann_c_client,
+  rrdtool,
+  udev,
+  varnish,
+  xen,
+  yajl,
+  # Defaults to `null` for all supported plugins (except xen, which is marked as
+  # insecure), otherwise a list of plugin names for a custom build
+  enabledPlugins ? null,
+}:
+
+let
+  # Plugins that have dependencies.
+  # Please help to extend these!
+  plugins = {
+    amqp.buildInputs = [
+      yajl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ rabbitmq-c ];
+    apache.buildInputs = [ curl ];
+    ascent.buildInputs = [
+      curl
+      libxml2
+    ];
+    bind.buildInputs = [
+      curl
+      libxml2
+    ];
+    ceph.buildInputs = [ yajl ];
+    curl.buildInputs = [ curl ];
+    curl_json.buildInputs = [
+      curl
+      yajl
+    ];
+    curl_xml.buildInputs = [
+      curl
+      libxml2
+    ];
+    dbi.buildInputs = [ libdbi ];
+    disk.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      udev
+    ];
+    dns.buildInputs = [ libpcap ];
+    ipmi.buildInputs = [ openipmi ];
+    iptables.buildInputs = [
+      libpcap
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      iptables
+      libmnl
+    ];
+    java.buildInputs = [
+      jdk
+      libgcrypt
+      libxml2
+    ];
+    log_logstash.buildInputs = [ yajl ];
+    lua.buildInputs = [ lua ];
+    memcachec.buildInputs = [
+      libmemcached
+      cyrus_sasl
+    ];
+    modbus.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libmodbus ];
+    mqtt.buildInputs = [ mosquitto ];
+    mysql.buildInputs = lib.optionals (libmysqlclient != null) [
+      libmysqlclient
+    ];
+    netlink.buildInputs = [
+      libpcap
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libmnl
+    ];
+    network.buildInputs = [ libgcrypt ];
+    nginx.buildInputs = [ curl ];
+    notify_desktop.buildInputs = [
+      libnotify
+      gdk-pixbuf
+    ];
+    notify_email.buildInputs = [ libesmtp ];
+    openldap.buildInputs = [ openldap ];
+    ovs_events.buildInputs = [ yajl ];
+    ovs_stats.buildInputs = [ yajl ];
+    perl.buildInputs = [ perl ];
+    pinba.buildInputs = [ protobufc ];
+    ping.buildInputs = [ liboping ];
+    postgresql.buildInputs = [ libpq ];
+    python.buildInputs = [ python3 ];
+    redis.buildInputs = [ hiredis ];
+    rrdcached.buildInputs = [
+      rrdtool
+      libxml2
+    ];
+    rrdtool.buildInputs = [
+      rrdtool
+      libxml2
+    ];
+    sensors.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ lm_sensors ];
+    sigrok.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      libsigrok
+      udev
+    ];
+    smart.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      libatasmart
+      udev
+    ];
+    snmp.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
+    snmp_agent.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
+    varnish.buildInputs = [
+      curl
+      varnish
+    ];
+    virt.buildInputs = [
+      libvirt
+      libxml2
+      yajl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      lvm2
+      udev
+    ];
+    write_http.buildInputs = [
+      curl
+      yajl
+    ];
+    write_kafka.buildInputs = [
+      yajl
+      rdkafka
+    ];
+    write_log.buildInputs = [ yajl ];
+    write_mongodb.buildInputs = [ mongoc ];
+    write_prometheus.buildInputs = [
+      protobufc
+      libmicrohttpd
+    ];
+    write_redis.buildInputs = [ hiredis ];
+    write_riemann.buildInputs = [
+      protobufc
+      riemann_c_client
+    ];
+    xencpu.buildInputs = [ xen ];
+  };
+
+  configureFlags = lib.optionals (enabledPlugins != null) (
+    [ "--disable-all-plugins" ] ++ (map (plugin: "--enable-${plugin}") enabledPlugins)
+  );
+
+  pluginBuildInputs =
+    plugin:
+    lib.optionals (
+      plugins ? ${plugin} && plugins.${plugin} ? buildInputs
+    ) plugins.${plugin}.buildInputs;
+
+  buildInputs =
+    if enabledPlugins == null then
+      builtins.concatMap pluginBuildInputs (builtins.attrNames (removeAttrs plugins [ "xencpu" ]))
+    else
+      builtins.concatMap pluginBuildInputs enabledPlugins;
+in
+{
+  inherit configureFlags buildInputs;
+}
diff --git a/pkgs/tools/system/collectd/data.nix b/pkgs/tools/system/collectd/data.nix
deleted file mode 100644
index 52e394db40b8..000000000000
--- a/pkgs/tools/system/collectd/data.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, collectd }:
-
-stdenv.mkDerivation {
-  pname = "collectd-data";
-  inherit (collectd) meta src version;
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  installPhase = ''
-    install -Dm444 -t $out/share/collectd/ src/*.{db,conf}
-  '';
-}
diff --git a/pkgs/tools/system/collectd/default.nix b/pkgs/tools/system/collectd/default.nix
deleted file mode 100644
index f9359ae08dc7..000000000000
--- a/pkgs/tools/system/collectd/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  callPackage,
-  autoreconfHook,
-  pkg-config,
-  libtool,
-  bison,
-  flex,
-  perl,
-  nixosTests,
-  enabledPlugins ? null,
-}:
-let
-  plugins = callPackage ./plugins.nix { inherit enabledPlugins; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "collectd";
-  version = "5.12.0";
-
-  src = fetchFromGitHub {
-    owner = "collectd";
-    repo = "collectd";
-    tag = "collectd-${finalAttrs.version}";
-    hash = "sha256-UTlCY1GPRpbdQFLFUDjNr1PgEdGv4WNtjr8TYbxHK5A=";
-  };
-
-  # All of these are going to be included in the next release
-  patches = [
-    # fix -t never printing syntax errors
-    # should be included in next release
-    (fetchpatch {
-      name = "fix-broken-dash-t-option.patch";
-      url = "https://github.com/collectd/collectd/commit/3f575419e7ccb37a3b10ecc82adb2e83ff2826e1.patch";
-      hash = "sha256-XkDxLITmG0FLpgf8Ut1bDqulM4DmPs8Xrec2QB1tkks=";
-    })
-    (fetchpatch {
-      name = "no_include_longintrepr.patch";
-      url = "https://github.com/collectd/collectd/commit/623e95394e0e62e7f9ced2104b786d21e9c0bf53.patch";
-      hash = "sha256-0eD7yNW3TWVyNMpLsADhYFDvy6COoCaI0kS1XJrwDgM=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    bison
-    flex
-    perl # for pod2man
-  ];
-
-  buildInputs = [
-    libtool
-  ]
-  ++ plugins.buildInputs;
-
-  configureFlags = [
-    "--localstatedir=/var"
-    "--disable-werror"
-  ]
-  ++ plugins.configureFlags
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "--with-fp-layout=nothing" ];
-
-  # Used in `src/virt.c`
-  env.NIX_CFLAGS_COMPILE = "-DATTRIBUTE_UNUSED=__attribute__((unused))";
-
-  # do not create directories in /var during installPhase
-  postConfigure = ''
-    substituteInPlace Makefile --replace-fail '$(mkinstalldirs) $(DESTDIR)$(localstatedir)/' '#'
-  '';
-
-  postInstall = ''
-    if [ -d $out/share/collectd/java ]; then
-      mv $out/share/collectd/java $out/share/
-    fi
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.tests = {
-    inherit (nixosTests) collectd;
-  };
-
-  meta = {
-    description = "Daemon which collects system performance statistics periodically";
-    homepage = "https://collectd.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bjornfor ];
-  };
-})
diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
deleted file mode 100644
index b871112d14bf..000000000000
--- a/pkgs/tools/system/collectd/plugins.nix
+++ /dev/null
@@ -1,200 +0,0 @@
-{
-  lib,
-  stdenv,
-  curl,
-  hiredis,
-  iptables,
-  jdk,
-  libatasmart,
-  libdbi,
-  libesmtp,
-  libgcrypt,
-  libmemcached,
-  cyrus_sasl,
-  libmodbus,
-  libmicrohttpd,
-  libmnl,
-  libmysqlclient,
-  libnotify,
-  gdk-pixbuf,
-  liboping,
-  libpcap,
-  libpq,
-  libsigrok,
-  libvirt,
-  libxml2,
-  lua,
-  lvm2,
-  lm_sensors,
-  mongoc,
-  mosquitto,
-  net-snmp,
-  openldap,
-  openipmi,
-  perl,
-  protobufc,
-  python3,
-  rabbitmq-c,
-  rdkafka,
-  riemann_c_client,
-  rrdtool,
-  udev,
-  varnish,
-  xen,
-  yajl,
-  # Defaults to `null` for all supported plugins (except xen, which is marked as
-  # insecure), otherwise a list of plugin names for a custom build
-  enabledPlugins ? null,
-}:
-
-let
-  # Plugins that have dependencies.
-  # Please help to extend these!
-  plugins = {
-    amqp.buildInputs = [
-      yajl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ rabbitmq-c ];
-    apache.buildInputs = [ curl ];
-    ascent.buildInputs = [
-      curl
-      libxml2
-    ];
-    bind.buildInputs = [
-      curl
-      libxml2
-    ];
-    ceph.buildInputs = [ yajl ];
-    curl.buildInputs = [ curl ];
-    curl_json.buildInputs = [
-      curl
-      yajl
-    ];
-    curl_xml.buildInputs = [
-      curl
-      libxml2
-    ];
-    dbi.buildInputs = [ libdbi ];
-    disk.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-      udev
-    ];
-    dns.buildInputs = [ libpcap ];
-    ipmi.buildInputs = [ openipmi ];
-    iptables.buildInputs = [
-      libpcap
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      iptables
-      libmnl
-    ];
-    java.buildInputs = [
-      jdk
-      libgcrypt
-      libxml2
-    ];
-    log_logstash.buildInputs = [ yajl ];
-    lua.buildInputs = [ lua ];
-    memcachec.buildInputs = [
-      libmemcached
-      cyrus_sasl
-    ];
-    modbus.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libmodbus ];
-    mqtt.buildInputs = [ mosquitto ];
-    mysql.buildInputs = lib.optionals (libmysqlclient != null) [
-      libmysqlclient
-    ];
-    netlink.buildInputs = [
-      libpcap
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libmnl
-    ];
-    network.buildInputs = [ libgcrypt ];
-    nginx.buildInputs = [ curl ];
-    notify_desktop.buildInputs = [
-      libnotify
-      gdk-pixbuf
-    ];
-    notify_email.buildInputs = [ libesmtp ];
-    openldap.buildInputs = [ openldap ];
-    ovs_events.buildInputs = [ yajl ];
-    ovs_stats.buildInputs = [ yajl ];
-    perl.buildInputs = [ perl ];
-    pinba.buildInputs = [ protobufc ];
-    ping.buildInputs = [ liboping ];
-    postgresql.buildInputs = [ libpq ];
-    python.buildInputs = [ python3 ];
-    redis.buildInputs = [ hiredis ];
-    rrdcached.buildInputs = [
-      rrdtool
-      libxml2
-    ];
-    rrdtool.buildInputs = [
-      rrdtool
-      libxml2
-    ];
-    sensors.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ lm_sensors ];
-    sigrok.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-      libsigrok
-      udev
-    ];
-    smart.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-      libatasmart
-      udev
-    ];
-    snmp.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
-    snmp_agent.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
-    varnish.buildInputs = [
-      curl
-      varnish
-    ];
-    virt.buildInputs = [
-      libvirt
-      libxml2
-      yajl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      lvm2
-      udev
-    ];
-    write_http.buildInputs = [
-      curl
-      yajl
-    ];
-    write_kafka.buildInputs = [
-      yajl
-      rdkafka
-    ];
-    write_log.buildInputs = [ yajl ];
-    write_mongodb.buildInputs = [ mongoc ];
-    write_prometheus.buildInputs = [
-      protobufc
-      libmicrohttpd
-    ];
-    write_redis.buildInputs = [ hiredis ];
-    write_riemann.buildInputs = [
-      protobufc
-      riemann_c_client
-    ];
-    xencpu.buildInputs = [ xen ];
-  };
-
-  configureFlags = lib.optionals (enabledPlugins != null) (
-    [ "--disable-all-plugins" ] ++ (map (plugin: "--enable-${plugin}") enabledPlugins)
-  );
-
-  pluginBuildInputs =
-    plugin:
-    lib.optionals (
-      plugins ? ${plugin} && plugins.${plugin} ? buildInputs
-    ) plugins.${plugin}.buildInputs;
-
-  buildInputs =
-    if enabledPlugins == null then
-      builtins.concatMap pluginBuildInputs (builtins.attrNames (removeAttrs plugins [ "xencpu" ]))
-    else
-      builtins.concatMap pluginBuildInputs enabledPlugins;
-in
-{
-  inherit configureFlags buildInputs;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bd7152e51f0..65fe67e6152e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1960,10 +1960,6 @@ with pkgs;
     enableWispr = false;
   };
 
-  collectd = callPackage ../tools/system/collectd { };
-
-  collectd-data = callPackage ../tools/system/collectd/data.nix { };
-
   unify = with python3Packages; toPythonApplication unify;
 
   inherit (import ../development/libraries/libsbsms pkgs)
