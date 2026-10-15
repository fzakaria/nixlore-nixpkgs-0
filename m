From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.updater: write json files instead of editing nix
Date: Thu, 15 Oct 2026 11:40:46 +0000
Message-ID: <573007.rc4282500672@nixpkgs.nixlore.dev>
In-Reply-To: <573007.rc4276396369@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev> <573007.rc4276396369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007#discussion_r4282500672
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
> @@ -18,37 +18,26 @@
> [...]
> -    aarch64-darwin = {
> -      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.dmg";
> -      hash = "sha256-nkkJ80rc1bApEBMZT0ZjZQcnhkzAG3i1p9GhQUA4gT4=";
> -    };
> -  };
> -  # update-script-end: urls
> +  inherit (stdenv.hostPlatform) system;
> +  inherit (lib.importJSON ./version.json)


> bind `versionInfo = importJSON ./version.json` and inherit from that

E.g. we could do:

```diff
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index f8624228f05f..2899c0af1753 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -19,26 +19,18 @@
 }:
 let
   inherit (stdenv.hostPlatform) system;
-  inherit (lib.importJSON ./version.json)
-    version
-    buildNumber
-    urls
-    ;
+  versionInfo = lib.importJSON ./version.json;
 in
 (jetbrains.mkJetBrainsProduct {
-  inherit
-    jetbrains-libdbm
-    fsnotifier
-    version
-    buildNumber
-    ;
+  inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "clion";
 
   wmClass = "jetbrains-clion";
   product = "CLion";
 
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
```
