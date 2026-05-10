From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use structuredAttrs instead of passAsFile
Date: Sun, 10 May 2026 12:32:15 +0000
Message-ID: <498928.c4415291511@nixpkgs.nixlore.dev>
In-Reply-To: <498928@nixpkgs.nixlore.dev>
References: <498928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498928#issuecomment-4415291511
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `formats.pythonVars` currently on `staging-next`
```
netbox-settings.py> Traceback (most recent call last):
netbox-settings.py>   File "/nix/store/33ydkldyc42ikn3yyr5z1yl53hfgz1dm-pythonGen", line 22, in <module>
netbox-settings.py>     with open(os.environ["importsPath"], "r") as f:
netbox-settings.py>               ~~~~~~~~~~^^^^^^^^^^^^^^^
netbox-settings.py>   File "<frozen os>", line 717, in __getitem__
netbox-settings.py> KeyError: 'importsPath'
error: builder for '/nix/store/mc1fsigqn5yf4sxnrymydk5khw53shzb-netbox-settings.py.drv' failed with exit code 1;
```
can be reproduced with
```
File: netbox.patch


diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 65f761373c..06d4238bf2 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -129,6 +129,14 @@
         NetBox package to use.
       '';
     };
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      description = ''
+        Package to the finalized Netbox package, including config.
+        This is automatically set by the module.
+      '';
+    };

     port = lib.mkOption {
       type = lib.types.port;
@@ -237,6 +245,7 @@

   config = lib.mkIf cfg.enable {
     services.netbox = {
+      finalPackage = pkg;
       plugins = lib.mkIf cfg.enableLdap (ps: [ ps.django-auth-ldap ]);
       settings = {
         STATIC_ROOT = staticDir;
```
```
patch -p1 < ../netbox.patch && nix-build -A nixosTests.netbox_4_5.config.nodes.machine.services.netbox.finalPackage
```
