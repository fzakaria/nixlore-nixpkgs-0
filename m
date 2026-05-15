From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.1.0 -> 4.3.0
Date: Fri, 15 May 2026 15:58:29 +0000
Message-ID: <519131.rc3249403329@nixpkgs.nixlore.dev>
In-Reply-To: <519131.rc3221673083@nixpkgs.nixlore.dev>
References: <519131@nixpkgs.nixlore.dev> <519131.rc3221673083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519131#discussion_r3249403329
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
> @@ -42,10 +42,6 @@ rustPlatform.buildRustPackage {
>      # Hardcode a shell
>      substituteInPlace daemon/src/repositories/utils.rs \
>        --replace-fail 'Command::new("sh")' 'Command::new("${runtimeShell}")'
> -
> -    # This is supposed to be a "nix-compatible file path", but there is nothing that actually does the substitution

Still needs `pkg-config` to actually be added to the build environment, and `hwdata` to be made available to `pkg-config`:

```diff
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 7358a9dd5f83..01e7e4aecde4 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -2,6 +2,7 @@
   rustPlatform,
   testers,
   hwdata,
+  pkg-config,
   libdrm,
   coolercontrol,
   runtimeShell,
@@ -24,9 +25,13 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-f0SsTwriUo2rD97L+Z/bq7UahOSLjYjH8bbXg/Hx5qE=";
 
-  buildInputs = [ libdrm ];
+  buildInputs = [
+    hwdata
+    libdrm
+  ];
 
   nativeBuildInputs = [
+    pkg-config
     protobuf
     addDriverRunpath
     python3Packages.wrapPython
```
