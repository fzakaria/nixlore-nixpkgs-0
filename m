From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Sat, 19 Jul 2025 21:31:08 +0000
Message-ID: <426186.c3092582638@nixpkgs.nixlore.dev>
In-Reply-To: <426186@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#issuecomment-3092582638
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the culprit netdata/netdata#20345

Here is a patch for the split plugin. I also took the liberty to sort a couple stuff.

```patch
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 3a97938d07b1..c58e107f3321 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -49,12 +49,13 @@
   withEbpf ? false,
   withIpmi ? (stdenv.hostPlatform.isLinux),
   withLibbacktrace ? true,
+  withML ? true,
   withNdsudo ? false,
   withNetfilter ? (stdenv.hostPlatform.isLinux),
   withNetworkViewer ? (stdenv.hostPlatform.isLinux),
   withSsl ? true,
   withSystemdJournal ? (stdenv.hostPlatform.isLinux),
-  withML ? true,
+  withSystemdUnits ? (stdenv.hostPlatform.isLinux),
 }:
 stdenv.mkDerivation (finalAttrs: {
   version = "2.6.0";
@@ -119,7 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
       libnetfilter_acct
     ]
     ++ lib.optionals withSsl [ openssl ]
-    ++ lib.optionals withSystemdJournal [ systemd ];
+    ++ lib.optionals withSystemdJournal [ systemd ]
+    ++ lib.optionals withSystemdUnits [ systemd ];
 
   patches =
     [
@@ -168,24 +170,28 @@ stdenv.mkDerivation (finalAttrs: {
          $out/libexec/netdata/plugins.d/slabinfo.plugin.org
       mv $out/libexec/netdata/plugins.d/debugfs.plugin \
          $out/libexec/netdata/plugins.d/debugfs.plugin.org
-      ${lib.optionalString withSystemdJournal ''
-        mv $out/libexec/netdata/plugins.d/systemd-journal.plugin \
-           $out/libexec/netdata/plugins.d/systemd-journal.plugin.org
-      ''}
       ${lib.optionalString withIpmi ''
         mv $out/libexec/netdata/plugins.d/freeipmi.plugin \
            $out/libexec/netdata/plugins.d/freeipmi.plugin.org
       ''}
-      ${lib.optionalString withNetworkViewer ''
-        mv $out/libexec/netdata/plugins.d/network-viewer.plugin \
-           $out/libexec/netdata/plugins.d/network-viewer.plugin.org
-      ''}
       ${lib.optionalString withNdsudo ''
         mv $out/libexec/netdata/plugins.d/ndsudo \
           $out/libexec/netdata/plugins.d/ndsudo.org
 
         ln -s /var/lib/netdata/ndsudo/ndsudo $out/libexec/netdata/plugins.d/ndsudo
       ''}
+      ${lib.optionalString withNetworkViewer ''
+        mv $out/libexec/netdata/plugins.d/network-viewer.plugin \
+           $out/libexec/netdata/plugins.d/network-viewer.plugin.org
+      ''}
+      ${lib.optionalString withSystemdJournal ''
+        mv $out/libexec/netdata/plugins.d/systemd-journal.plugin \
+           $out/libexec/netdata/plugins.d/systemd-journal.plugin.org
+      ''}
+      ${lib.optionalString withSystemdUnits ''
+        mv $out/libexec/netdata/plugins.d/systemd-units.plugin \
+           $out/libexec/netdata/plugins.d/systemd-units.plugin.org
+      ''}
     '';
 
   preConfigure = ''
@@ -224,13 +230,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_EXPORTER_PROMETHEUS_REMOTE_WRITE" withConnPrometheus)
     (lib.cmakeBool "ENABLE_JEMALLOC" true)
     (lib.cmakeBool "ENABLE_LIBBACKTRACE" withLibbacktrace)
+    (lib.cmakeBool "ENABLE_ML" withML)
     (lib.cmakeBool "ENABLE_PLUGIN_CUPS" withCups)
     (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
     (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
     (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
     (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
+    (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_UNITS" withSystemdUnits)
     (lib.cmakeBool "ENABLE_PLUGIN_XENSTAT" false)
-    (lib.cmakeBool "ENABLE_ML" withML)
     # Suggested by upstream.
     "-G Ninja"
   ] ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_PATH=${dlib.src}";
```
