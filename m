From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: fix build
Date: Fri, 17 Jul 2026 20:51:56 +0000
Message-ID: <542808.rc3606078986@nixpkgs.nixlore.dev>
In-Reply-To: <542808.patch.183da9734f30@nixpkgs.nixlore.dev>
References: <542808@nixpkgs.nixlore.dev> <542808.patch.183da9734f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542808#discussion_r3606078986
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
> @@ -80,18 +80,14 @@ symlinkJoin {
> [...]
>          --prefix PATH : ${lib.makeBinPath [ xrandr ]}
>          --set LD_LIBRARY_PATH $runtimeDependencies
>        ''}
>      )
> -
> -    glibPostInstallHook
> -    gappsWrapperArgsHook
> -    wrapGAppsHook

```suggestion
    wrapGApp "$out/bin/ModrinthApp"
```

We could also just call the function directly for the specific output. This would only require a single line change. All other things could be kept as is.

```patch
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 7772da261cd1..101823c808b9 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -91,7 +91,7 @@ symlinkJoin {
 
     glibPostInstallHook
     gappsWrapperArgsHook
-    wrapGAppsHook
+    wrapGApp "$out/bin/ModrinthApp"
   '';
 
   meta = {
```
