From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Tue, 05 Aug 2025 17:20:04 +0000
Message-ID: <425607.c3155977938@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3155977938
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.1.42 is out, I also had kiro make itself an updater script, not sure the best way to share though.
```diff
--- pkgs/by-name/ki/kiro/package.nix.backup     2025-08-05 12:23:59.475847100 -0400
+++ pkgs/by-name/ki/kiro/package.nix    2025-08-05 12:28:15.840931943 -0400
@@ -10,20 +10,20 @@
 
 let
   inherit (stdenv) hostPlatform;
-  version = "0.1.25";
+  version = "0.1.42";
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://prod.download.desktop.kiro.dev/releases/202507232027--distro-linux-x64-tar-gz/202507232027-distro-linux-x64.tar.gz";
-      hash = "sha256-XxtJS7hLUKHJG0HhiA2Fyt7wNh5YebOOYadvNvXCKzc=";
+      url = "https://prod.download.desktop.kiro.dev/releases/202508020245--distro-linux-x64-tar-gz/202508020245-distro-linux-x64.tar.gz";
+      hash = "sha256-2kUx4PEqVcLF2/gk1+bxjeVrfX6wOxfRpLeMevNNsR8=";
     };
     aarch64-linux = sources.x86_64-linux; # "universal" package
     x86_64-darwin = fetchurl {
-      url = "https://prod.download.desktop.kiro.dev/releases/202507232041-Kiro-dmg-darwin-x64.dmg";
-      hash = "sha256-dH+aQ8IKqGC0TLMlOQFk7UYhL5/dWSOwLXD417bBpWk=";
+      url = "https://prod.download.desktop.kiro.dev/releases/202508020251-Kiro-dmg-darwin-x64.dmg";
+      hash = "sha256-8P562N6b4PyNYgNICyrlVxphkQjXdv80VEXtk71iabE=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://prod.download.desktop.kiro.dev/releases/202507232015-Kiro-dmg-darwin-arm64.dmg";
-      hash = "sha256-GQ40ZirD+MEHcS6B7i7xl0wYCPspvokRrMuD3eqZQM4=";
+      url = "https://prod.download.desktop.kiro.dev/releases/202508020230-Kiro-dmg-darwin-arm64.dmg";
+      hash = "sha256-YBHnFmoVfrl4chEkj9YBP2aUZ4g9UY9AixgCFKV5FVU=";
     };
   };
   src = sources.${hostPlatform.system} or (throw "Unsupported platform for Kiro");
```
