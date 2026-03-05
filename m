From: "ambiso" <ambiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Thu, 05 Mar 2026 13:55:04 +0000
Message-ID: <496839.c4005227232@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4005227232
X-GitHub-Login: ambiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the service also requires `pkgs.coreutils` in service PATH I guess?

Yes and systemd for systemd-creds.

Maybe wrapping it with writeShellApplication would be cleanest(?)

Something like:

```nix
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 07e365f1f6b6..d8a0a40f73be 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -39,6 +39,7 @@
   xhtml1,
   json_c,
   writeScript,
+  writeShellApplication,
   nixosTests,
 
   # Linux
@@ -181,10 +182,22 @@ stdenv.mkDerivation rec {
     substituteInPlace src/libxl/libxl_capabilities.h \
      --replace-fail /usr/lib/xen ${xen}/libexec/xen
   ''
-  + ''
-    substituteInPlace src/secret/virt-secret-init-encryption.service.in \
-      --replace-fail /usr/bin/sh ${runtimeShell}
-  '';
+  + lib.optionalString isLinux (
+    let
+      script = writeShellApplication {
+        name = "virt-secret-init-encryption-sh";
+        runtimeInputs = [
+          coreutils
+          systemd
+        ];
+        text = ''exec ${runtimeShell} "$@"'';
+      };
+    in
+    ''
+      substituteInPlace src/secret/virt-secret-init-encryption.service.in \
+        --replace-fail /usr/bin/sh ${script}/bin/virt-secret-init-encryption-sh
+    ''
+  );
 
   strictDeps = true;
```

Still get the following error with this change though:

```
Mar 05 13:53:27 nixos systemd-creds[653]: Credential secret file '/var/lib/systemd/credential.secret' is not located on encrypted media, using anyway.
Mar 05 13:53:27 nixos systemd-creds[653]: Failed to write result: No such file or directory
```

I'm not sure who is supposed to create the credential.secret or why libvirt would need it in the first place.
