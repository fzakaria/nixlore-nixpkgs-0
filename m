From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida python add update script
Date: Thu, 11 Jun 2026 08:47:41 +0000
Message-ID: <529874.c4678801773@nixpkgs.nixlore.dev>
In-Reply-To: <529874@nixpkgs.nixlore.dev>
References: <529874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529874#issuecomment-4678801773
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least it works fine when I've tested it, and I can build it as well after the update. So I think it should be OK :)

```console
$ git diff
$ nix-shell maintainers/scripts/update.nix --argstr package python3Packages.frida-python

Going to be running update for following packages:
 - python3.13-frida-python-17.5.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - python3.13-frida-python-17.5.1: UPDATING ...
 - python3.13-frida-python-17.5.1: DONE.

Packages updated!
$ git diff
diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
index 4407b2a21441..cedf8198bdcf 100644
--- a/pkgs/development/python-modules/frida-python/default.nix
+++ b/pkgs/development/python-modules/frida-python/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 }:
 let
-  version = "17.5.1";
+  version = "17.11.0";
   format = "wheel";
   inherit (stdenvNoCC.hostPlatform) system;

@@ -13,19 +13,19 @@ let
   pypiMeta =
     {
       x86_64-linux = {
-        hash = "sha256-gUYHLjKLoUI/aXzB+aU5yvfmObcA9hctkBqLgZxHvi0=";
+        hash = "sha256-lX65pfNPtSRSoQ2is9zZKy+EY/k+9y8N+lOtQyjUzbI=";
         platform = "manylinux1_x86_64";
       };
       aarch64-linux = {
-        hash = "sha256-zU9mmxU8WWs2dG3lHnSiY0oTDN2tUFTMolV22SHtBbc=";
+        hash = "sha256-d5NP4LNN2xQXlnFgBGX7C9rdwIs1/4BZMznj+wmE46Y=";
         platform = "manylinux2014_aarch64";
       };
       x86_64-darwin = {
-        hash = "sha256-hgsUQHS/DCVXSMm8ViC4zd/UVvEqYH7uwedv4ag48Mc=";
+        hash = "sha256-7DqnbwUiSb7Jb4NyXLUAFEQ1b45+qNg2pvuFF99Xo2U=";
         platform = "macosx_10_13_x86_64";
       };
       aarch64-darwin = {
-        hash = "sha256-HgjAVeACzWis0WFgf/D40GAqMbqSmZ8XBilgID3Yk5A=";
+        hash = "sha256-Ehq6L2gudTp/gqVdwrCMR/GGueLphmoGcel8hdFHOqM=";
         platform = "macosx_11_0_arm64";
       };
     }
$ nix-build -A python3Packages.frida-python
/nix/store/pshfrgxr03r0wd5pzxbfgz06nzqrsfvc-python3.13-frida-python-17.11.0
```
