From: "Jake Clark" <nixpkgs@jnclark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix-web-service: init
Date: Sun, 08 Mar 2026 03:08:04 +0000
Message-ID: <497779.patch.11bf6d4286dc@nixpkgs.nixlore.dev>
In-Reply-To: <497779@nixpkgs.nixlore.dev>
References: <497779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497779/commits/11bf6d4286dce8b86b36721a77c076ec17bcc385
X-GitHub-Login: jnclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the existing nixpkgs zabbix packaging to package the zabbix web
service, used for generating and sending scheduled reports.

Upstream documentation: https://www.zabbix.com/documentation/current/en/manual/concepts/web_service
---
 .../servers/monitoring/zabbix/web-service.nix | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/servers/monitoring/zabbix/web-service.nix

diff --git a/pkgs/servers/monitoring/zabbix/web-service.nix b/pkgs/servers/monitoring/zabbix/web-service.nix
new file mode 100644
index 000000000000..8eae9670ba15
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/web-service.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+  autoreconfHook,
+  pkg-config,
+}:
+
+import ./versions.nix (
+  {
+    version,
+    hash,
+    ...
+  }:
+  buildGoModule {
+    pname = "zabbix-web-service";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://cdn.zabbix.com/zabbix/sources/stable/${lib.versions.majorMinor version}/zabbix-${version}.tar.gz";
+      inherit hash;
+    };
+
+    modRoot = "src/go";
+
+    vendorHash = null;
+
+    nativeBuildInputs = [
+      autoreconfHook
+      pkg-config
+    ];
+    buildInputs = [ ];
+
+    # need to provide GO* env variables & patch for reproducibility
+    postPatch = ''
+      substituteInPlace src/go/Makefile.am \
+        --replace-fail '`go env GOOS`' "$GOOS" \
+        --replace-fail '`go env GOARCH`' "$GOARCH" \
+        --replace-fail '`date +%H:%M:%S`' "00:00:00" \
+        --replace-fail '`date +"%b %_d %Y"`' "Jan 1 1970"
+    '';
+
+    preConfigure = ''
+      ./configure \
+        --prefix=${placeholder "out"} \
+        --enable-webservice
+    '';
+
+    # as stated in agent2.nix, zabbix build process is complex to get
+    # right in nix. We again use automake to build the go project
+    # ensuring proper access to the go vendor directory
+    buildPhase = ''
+      cd ../..
+      make
+    '';
+
+    installPhase = ''
+      mkdir -p $out/sbin
+
+      install -Dm0644 src/go/conf/zabbix_web_service.conf $out/etc/zabbix_web_service.conf
+      install -Dm0755 src/go/bin/zabbix_web_service $out/bin/zabbix_web_service
+    '';
+
+    meta = {
+      description = "Enterprise-class open source distributed monitoring solution (web service for generating and sending scheduled reports)";
+      homepage = "https://www.zabbix.com/";
+      license =
+        if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [
+        aanderse
+        bstanderline
+        jnclark
+      ];
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fc736912ef5..6b735729ea47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7751,6 +7751,7 @@ with pkgs;
       (callPackages ../servers/monitoring/zabbix/server.nix { postgresqlSupport = true; }).${version};
     web = (callPackages ../servers/monitoring/zabbix/web.nix { }).${version};
     agent2 = (callPackages ../servers/monitoring/zabbix/agent2.nix { }).${version};
+    web-service = (callPackages ../servers/monitoring/zabbix/web-service.nix { }).${version};
 
     # backwards compatibility
     server = server-pgsql;
